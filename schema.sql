USE ArmInspector;
GO

CREATE TABLE aerodrome (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(100) NOT NULL,
    icao_code   NVARCHAR(4)   NOT NULL UNIQUE
                CHECK (LEN(icao_code) = 4),
    location    NVARCHAR(200) NULL,
    category    NVARCHAR(5)   NOT NULL
                CHECK (category IN ('I','II','III','IIIA','IIIB')),
    is_active   BIT           NOT NULL DEFAULT 1
);

CREATE TABLE inspector (
    id                  INT IDENTITY(1,1) PRIMARY KEY,
    full_name           NVARCHAR(150) NOT NULL,
    email               NVARCHAR(100) NOT NULL UNIQUE,
    certificate_number  NVARCHAR(50)  NULL UNIQUE,
    is_active           BIT           NOT NULL DEFAULT 1
);

CREATE TABLE light_equipment (
    id                     INT IDENTITY(1,1) PRIMARY KEY,
    aerodrome_id           INT           NOT NULL
                           REFERENCES aerodrome(id),
    equipment_type         NVARCHAR(30)  NOT NULL
                           CHECK (equipment_type IN (
                               'PAPI','VASI','ALS','REIL',
                               'APPROACH_LIGHTING','RUNWAY_LIGHTING',
                               'TAXIWAY_LIGHTING')),
    designation            NVARCHAR(50)  NOT NULL,
    manufacturer           NVARCHAR(100) NULL,
    install_date           DATE          NULL,
    last_calibration_date  DATE          NULL,
    status                 NVARCHAR(20)  NOT NULL DEFAULT 'operational'
                           CHECK (status IN ('operational','maintenance','decommissioned')),
    CONSTRAINT uq_equipment UNIQUE (aerodrome_id, designation)
);

CREATE TABLE inspection (
    id               INT IDENTITY(1,1) PRIMARY KEY,
    aerodrome_id     INT          NOT NULL REFERENCES aerodrome(id),
    inspector_id     INT          NOT NULL REFERENCES inspector(id),
    inspection_date  DATE         NOT NULL,
    inspection_type  NVARCHAR(20) NOT NULL
                     CHECK (inspection_type IN ('initial','periodic','unscheduled','follow_up')),
    result           NVARCHAR(20) NULL
                     CHECK (result IS NULL OR result IN ('compliant','non_compliant','pending')),
    note             NVARCHAR(500) NULL,
    CONSTRAINT uq_inspection UNIQUE (aerodrome_id, inspection_date, inspection_type)
);

CREATE TABLE certificate (
    id                  INT IDENTITY(1,1) PRIMARY KEY,
    certificate_number  NVARCHAR(50) NOT NULL UNIQUE,
    inspection_id       INT          NOT NULL REFERENCES inspection(id),
    issue_date          DATE         NOT NULL,
    expiry_date         DATE         NOT NULL,
    status              NVARCHAR(20) NOT NULL DEFAULT 'draft'
                        CHECK (status IN ('draft','submitted','under_review',
                                          'issued','suspended','expired',
                                          'revoked','rejected','cancelled')),
    CONSTRAINT ck_cert_dates CHECK (expiry_date > issue_date)
);

CREATE TABLE certificate_status_history (
    id              INT IDENTITY(1,1) PRIMARY KEY,
    certificate_id  INT           NOT NULL REFERENCES certificate(id),
    old_status      NVARCHAR(20)  NULL,
    new_status      NVARCHAR(20)  NOT NULL,
    changed_at      DATETIME      NOT NULL DEFAULT GETDATE(),
    comment         NVARCHAR(500) NULL
);

CREATE TABLE nonconformity (
    id             INT IDENTITY(1,1) PRIMARY KEY,
    inspection_id  INT           NOT NULL REFERENCES inspection(id),
    equipment_id   INT           NULL REFERENCES light_equipment(id),
    description    NVARCHAR(500) NOT NULL,
    severity       NVARCHAR(10)  NOT NULL
                   CHECK (severity IN ('critical','major','minor')),
    due_date       DATE          NULL,
    status         NVARCHAR(20)  NOT NULL DEFAULT 'open'
                   CHECK (status IN ('open','in_progress','resolved','closed','overdue')),
    CONSTRAINT ck_nc_critical_due CHECK (severity <> 'critical' OR due_date IS NOT NULL)
);

CREATE TABLE nonconformity_status_history (
    id               INT IDENTITY(1,1) PRIMARY KEY,
    nonconformity_id INT           NOT NULL REFERENCES nonconformity(id),
    old_status       NVARCHAR(20)  NULL,
    new_status       NVARCHAR(20)  NOT NULL,
    changed_at       DATETIME      NOT NULL DEFAULT GETDATE(),
    comment          NVARCHAR(500) NULL
);

CREATE TABLE report_export_log (
    id           INT IDENTITY(1,1) PRIMARY KEY,
    report_code  NVARCHAR(5)   NOT NULL CHECK (report_code IN ('R1','R2','R3')),
    params       NVARCHAR(500) NULL,
    exported_at  DATETIME      NOT NULL DEFAULT GETDATE(),
    file_name    NVARCHAR(200) NULL
);
GO

CREATE VIEW v_certificate_status AS
SELECT
    c.id,
    c.certificate_number,
    a.name AS aerodrome_name,
    a.icao_code,
    i.full_name AS inspector_name,
    c.status,
    c.issue_date,
    c.expiry_date,
    DATEDIFF(DAY, CAST(GETDATE() AS DATE), c.expiry_date) AS days_left,
    (SELECT COUNT(*) FROM nonconformity n
      WHERE n.inspection_id = c.inspection_id
        AND n.status IN ('open','in_progress','overdue')) AS open_nc
FROM certificate c
JOIN inspection ins ON ins.id = c.inspection_id
JOIN aerodrome a ON a.id = ins.aerodrome_id
JOIN inspector i ON i.id = ins.inspector_id;
GO

CREATE VIEW v_equipment_load AS
SELECT
    e.id,
    e.designation,
    e.equipment_type,
    a.name AS aerodrome_name,
    a.icao_code,
    e.status,
    (SELECT COUNT(*) FROM inspection ins
      WHERE ins.aerodrome_id = e.aerodrome_id) AS inspection_count,
    (SELECT COUNT(*) FROM nonconformity n
      WHERE n.equipment_id = e.id
        AND n.status IN ('open','in_progress','overdue')) AS open_nc
FROM light_equipment e
JOIN aerodrome a ON a.id = e.aerodrome_id;
GO

CREATE INDEX idx_equipment_aerodrome
    ON light_equipment(aerodrome_id);
GO

CREATE INDEX idx_inspection_aerodrome_date
    ON inspection(aerodrome_id, inspection_date);
GO

CREATE INDEX idx_certificate_status_expiry
    ON certificate(status, expiry_date);
GO

CREATE INDEX idx_nonconformity_status_due
    ON nonconformity(status, due_date);
GO

CREATE INDEX idx_history_certificate
    ON certificate_status_history(certificate_id, changed_at);
GO

CREATE TRIGGER trg_certificate_status_history
ON certificate
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO certificate_status_history
        (certificate_id, old_status, new_status, changed_at, comment)
    SELECT i.id, d.status, i.status, GETDATE(), NULL
    FROM inserted i
    JOIN deleted d ON d.id = i.id
    WHERE i.status <> d.status;
END;
GO

CREATE TRIGGER trg_certificate_issue_check
ON certificate
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN inspection ins ON ins.id = i.inspection_id
        WHERE i.status = 'issued' AND ins.result <> 'compliant'
    )
    BEGIN
        RAISERROR('Выдача сертификата возможна только по проверке с результатом compliant', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

CREATE TRIGGER trg_certificate_open_critical_check
ON certificate
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN nonconformity n ON n.inspection_id = i.inspection_id
        WHERE i.status = 'issued'
          AND n.severity = 'critical'
          AND n.status IN ('open','in_progress','overdue')
    )
    BEGIN
        RAISERROR('Есть открытые критичные несоответствия — выдача запрещена', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

CREATE TRIGGER trg_inspection_active_check
ON inspection
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN aerodrome a ON a.id = i.aerodrome_id
        WHERE a.is_active = 0
    )
    BEGIN
        RAISERROR('Проверка для неактивного аэродрома запрещена', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN inspector ins ON ins.id = i.inspector_id
        WHERE ins.is_active = 0
    )
    BEGIN
        RAISERROR('Проверка для неактивного инспектора запрещена', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

CREATE TRIGGER trg_nonconformity_status_history
ON nonconformity
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO nonconformity_status_history
        (nonconformity_id, old_status, new_status, changed_at, comment)
    SELECT i.id, d.status, i.status, GETDATE(), NULL
    FROM inserted i
    JOIN deleted d ON d.id = i.id
    WHERE i.status <> d.status;
END;
GO

CREATE TRIGGER trg_aerodrome_delete_guard
ON aerodrome
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1 FROM deleted d
        WHERE EXISTS (SELECT 1 FROM light_equipment e WHERE e.aerodrome_id = d.id)
           OR EXISTS (SELECT 1 FROM inspection ins WHERE ins.aerodrome_id = d.id)
    )
    BEGIN
        RAISERROR('Нельзя удалить аэродром с оборудованием или проверками', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
    DELETE FROM aerodrome WHERE id IN (SELECT id FROM deleted);
END;
GO

CREATE TRIGGER trg_certificate_dates_guard
ON certificate
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted WHERE expiry_date <= issue_date)
    BEGIN
        RAISERROR('Дата окончания должна быть позже даты выдачи', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

CREATE   PROCEDURE sp_report_r1
    @status       NVARCHAR(20) = NULL,
    @inspector_id INT          = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        c.certificate_number,
        a.name AS aerodrome,
        a.icao_code,
        i.full_name AS inspector,
        c.status,
        c.issue_date,
        c.expiry_date,
        DATEDIFF(DAY, CAST(GETDATE() AS DATE), c.expiry_date) AS days_left,
        (SELECT COUNT(*) FROM nonconformity n
          WHERE n.inspection_id = c.inspection_id
            AND n.status IN ('open','in_progress','overdue')) AS open_nc
    FROM certificate c
    JOIN inspection ins ON ins.id = c.inspection_id
    JOIN aerodrome a ON a.id = ins.aerodrome_id
    JOIN inspector i ON i.id = ins.inspector_id
    WHERE
        (
            (@status IS NULL AND c.status IN ('submitted','under_review','issued','suspended'))
            OR (@status IS NOT NULL AND c.status = @status)
        )
        AND (@inspector_id IS NULL OR ins.inspector_id = @inspector_id)
    ORDER BY c.expiry_date;
END;

GO
CREATE   PROCEDURE sp_report_r2
    @date_from   DATE         = NULL,
    @date_to     DATE         = NULL,
    @category    NVARCHAR(5)  = NULL,
    @min_count   INT          = 1
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        a.name AS aerodrome,
        a.icao_code,
        a.category,
        COUNT(DISTINCT ins.id) AS inspections_count,
        COUNT(DISTINCT c.id)   AS certificates_count,
        SUM(CASE WHEN c.status = 'issued' THEN 1 ELSE 0 END) AS issued_count,
        SUM(CASE WHEN n.status IN ('open','in_progress','overdue') THEN 1 ELSE 0 END) AS open_nc
    FROM aerodrome a
    LEFT JOIN inspection ins ON ins.aerodrome_id = a.id
        AND (@date_from IS NULL OR ins.inspection_date >= @date_from)
        AND (@date_to   IS NULL OR ins.inspection_date <= @date_to)
    LEFT JOIN certificate c ON c.inspection_id = ins.id
    LEFT JOIN nonconformity n ON n.inspection_id = ins.id
    WHERE (@category IS NULL OR a.category = @category)
    GROUP BY a.name, a.icao_code, a.category
    HAVING COUNT(DISTINCT ins.id) >= @min_count
    ORDER BY a.name;
END;

GO

CREATE   PROCEDURE sp_report_r3
    @control_date DATE         = NULL,
    @threshold    INT          = 30,
    @severity     NVARCHAR(10) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET @control_date = ISNULL(@control_date, CAST(GETDATE() AS DATE));

    -- Часть 1: истекающие сертификаты
    SELECT
        'CERT' AS kind,
        c.certificate_number AS doc_number,
        a.name AS aerodrome,
        a.icao_code,
        CAST(NULL AS NVARCHAR(50)) AS equipment,
        c.status,
        c.expiry_date AS base_date,
        DATEDIFF(DAY, @control_date, c.expiry_date) AS days_overdue,
        'Истекающий сертификат' AS reason
    FROM certificate c
    JOIN inspection ins ON ins.id = c.inspection_id
    JOIN aerodrome a ON a.id = ins.aerodrome_id
    WHERE c.status IN ('issued','suspended')
      AND DATEDIFF(DAY, @control_date, c.expiry_date) BETWEEN 0 AND @threshold

    UNION ALL

    -- Часть 2: просроченные несоответствия
    SELECT
        'NC' AS kind,
        CAST(n.id AS NVARCHAR(50)) AS doc_number,
        a.name AS aerodrome,
        a.icao_code,
        e.designation AS equipment,
        n.status,
        n.due_date AS base_date,
        DATEDIFF(DAY, n.due_date, @control_date) AS days_overdue,
        'Просроченное несоответствие: ' + n.description AS reason
    FROM nonconformity n
    JOIN inspection ins ON ins.id = n.inspection_id
    JOIN aerodrome a ON a.id = ins.aerodrome_id
    LEFT JOIN light_equipment e ON e.id = n.equipment_id
    WHERE n.due_date IS NOT NULL
      AND n.due_date < @control_date
      AND n.status NOT IN ('closed','resolved')
      AND (@severity IS NULL OR n.severity = @severity)
    ORDER BY days_overdue DESC;
END;

GO

