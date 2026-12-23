USE ArmInspector;
GO

DELETE FROM nonconformity_status_history;
DELETE FROM certificate_status_history;
DELETE FROM nonconformity;
DELETE FROM certificate;
DELETE FROM inspection;
DELETE FROM light_equipment;
DELETE FROM inspector;
DELETE FROM aerodrome;
DELETE FROM report_export_log;
GO

DISABLE TRIGGER trg_inspection_active_check ON inspection;
DISABLE TRIGGER trg_certificate_status_history ON certificate;
DISABLE TRIGGER trg_certificate_issue_check ON certificate;
DISABLE TRIGGER trg_certificate_open_critical_check ON certificate;
DISABLE TRIGGER trg_nonconformity_status_history ON nonconformity;
GO

SET IDENTITY_INSERT aerodrome ON;
INSERT INTO aerodrome(id, name, icao_code, location, category, is_active) VALUES
(1, 'Национальный аэропорт Минск', 'UMMS', 'Минск', 'II', 1),
(2, 'Аэропорт Гомель',            'UMGG', 'Гомель', 'I', 1),
(3, 'Аэропорт Брест',             'UMBB', 'Брест', 'I', 1),
(4, 'Аэропорт Витебск',           'UMWW', 'Витебск', 'I', 1),
(5, 'Аэропорт Могилёв',           'UMOO', 'Могилёв', 'III', 1);
SET IDENTITY_INSERT aerodrome OFF;
GO

SET IDENTITY_INSERT inspector ON;
INSERT INTO inspector(id, full_name, email, certificate_number, is_active) VALUES
(1, 'Иванов Иван Иванович',    'ivanov@caa.by',   'INS-001', 1),
(2, 'Петров Пётр Петрович',    'petrov@caa.by',   'INS-002', 1),
(3, 'Сидорова Анна Сергеевна', 'sidorova@caa.by', 'INS-003', 1),
(4, 'Козлов Дмитрий Олегович', 'kozlov@caa.by',   'INS-004', 0);
SET IDENTITY_INSERT inspector OFF;
GO

SET IDENTITY_INSERT light_equipment ON;
INSERT INTO light_equipment(id, aerodrome_id, equipment_type, designation, manufacturer, install_date, last_calibration_date, status) VALUES
(1,  1, 'PAPI',              'PAPI-01',    'ADB Safegate', '2020-05-10', '2025-11-01', 'operational'),
(2,  1, 'PAPI',              'PAPI-02',    'ADB Safegate', '2020-05-10', '2025-11-01', 'operational'),
(3,  1, 'ALS',               'ALS-01',     'Eaton',        '2019-08-15', '2025-10-20', 'operational'),
(4,  1, 'REIL',              'REIL-01',    'Eaton',        '2019-08-15', '2025-10-20', 'operational'),
(5,  1, 'RUNWAY_LIGHTING',   'RWY-01',     'ADB Safegate', '2021-03-01', '2025-09-15', 'operational'),
(6,  2, 'PAPI',              'PAPI-01',    'ADB Safegate', '2018-06-20', '2025-08-10', 'maintenance'),
(7,  2, 'ALS',               'ALS-01',     'Eaton',        '2018-06-20', '2025-08-10', 'operational'),
(8,  2, 'TAXIWAY_LIGHTING',  'TWY-01',     'Eaton',        '2018-06-20', '2025-08-10', 'operational'),
(9,  3, 'PAPI',              'PAPI-01',    'ADB Safegate', '2017-04-05', '2025-07-01', 'operational'),
(10, 3, 'REIL',              'REIL-01',    'Eaton',        '2017-04-05', '2025-07-01', 'operational'),
(11, 3, 'RUNWAY_LIGHTING',   'RWY-01',     'Eaton',        '2017-04-05', '2025-07-01', 'operational'),
(12, 4, 'VASI',              'VASI-01',    'OldCo',        '2015-09-12', '2024-12-01', 'decommissioned'),
(13, 4, 'APPROACH_LIGHTING', 'APP-01',     'Eaton',        '2016-02-18', '2025-06-15', 'operational'),
(14, 4, 'TAXIWAY_LIGHTING',  'TWY-01',     'Eaton',        '2016-02-18', '2025-06-15', 'operational'),
(15, 5, 'PAPI',              'PAPI-01',    'ADB Safegate', '2022-01-10', '2025-12-01', 'operational'),
(16, 5, 'ALS',               'ALS-01',     'Eaton',        '2022-01-10', '2025-12-01', 'operational'),
(17, 5, 'RUNWAY_LIGHTING',   'RWY-01',     'ADB Safegate', '2022-01-10', '2025-12-01', 'operational'),
(18, 5, 'TAXIWAY_LIGHTING',  'TWY-01',     'Eaton',        '2022-01-10', '2025-12-01', 'operational'),
(19, 4, 'REIL',              'REIL-01',    'Eaton',        '2016-02-18', '2025-06-15', 'operational'),
(20, 1, 'APPROACH_LIGHTING', 'APP-01',     'Eaton',        '2019-08-15', '2025-10-20', 'operational');
SET IDENTITY_INSERT light_equipment OFF;
GO

SET IDENTITY_INSERT inspection ON;
INSERT INTO inspection(id, aerodrome_id, inspector_id, inspection_date, inspection_type, result, note) VALUES
(1,  1, 1, '2025-10-05', 'periodic',    'compliant',     'Плановые смотры'),
(2,  1, 2, '2025-11-12', 'follow_up',   'compliant',     'Повтор по замечанию'),
(3,  1, 3, '2026-01-15', 'periodic',    'non_compliant', 'Выявлены замечания'),
(4,  2, 1, '2025-09-20', 'initial',     'compliant',     'Первичная проверка'),
(5,  2, 2, '2025-12-01', 'unscheduled', 'non_compliant', 'Внеплановая'),
(6,  3, 3, '2025-08-15', 'periodic',    'compliant',     'Без замечаний'),
(7,  3, 4, '2025-11-01', 'periodic',    'pending',       'Ожидает решения'),
(8,  4, 1, '2025-07-10', 'periodic',    'compliant',     'Плановые смотры'),
(9,  4, 2, '2025-10-20', 'follow_up',   'non_compliant', 'Повторно'),
(10, 5, 3, '2025-06-05', 'initial',     'compliant',     'Первичная'),
(11, 5, 4, '2025-09-15', 'periodic',    'pending',       'Ожидает'),
(12, 2, 1, '2026-02-01', 'periodic',    'pending',       'Новая проверка'),
(13, 4, 3, '2026-02-10', 'unscheduled', 'pending',       'Внеплановая'),
(14, 1, 1, '2025-05-01', 'periodic',    'compliant',     'Архивная'),
(15, 3, 2, '2025-04-01', 'periodic',    'compliant',     'Архивная');
SET IDENTITY_INSERT inspection OFF;
GO

SET IDENTITY_INSERT certificate ON;
INSERT INTO certificate(id, certificate_number, inspection_id, issue_date, expiry_date, status) VALUES
(1,  'CERT-2025-001', 1,  '2025-10-10', '2026-10-10', 'issued'),
(2,  'CERT-2025-002', 2,  '2025-11-20', '2026-11-20', 'issued'),
(3,  'CERT-2025-003', 4,  '2025-09-25', '2026-09-25', 'issued'),
(4,  'CERT-2025-004', 6,  '2025-08-20', '2026-08-20', 'issued'),
(5,  'CERT-2025-005', 8,  '2025-07-15', '2026-07-15', 'issued'),
(6,  'CERT-2025-006', 10, '2025-06-10', '2026-06-10', 'issued'),
(7,  'CERT-2026-007', 3,  '2026-01-20', '2027-01-20', 'draft'),
(8,  'CERT-2026-008', 5,  '2026-01-25', '2027-01-25', 'submitted'),
(9,  'CERT-2026-009', 9,  '2026-02-01', '2027-02-01', 'under_review'),
(10, 'CERT-2026-010', 14, '2025-05-10', '2026-05-10', 'expired'),
(11, 'CERT-2026-011', 15, '2025-04-10', '2026-04-10', 'expired'),
(12, 'CERT-2026-012', 7,  '2026-02-15', '2027-02-15', 'cancelled');
SET IDENTITY_INSERT certificate OFF;
GO

SET IDENTITY_INSERT nonconformity ON;
INSERT INTO nonconformity(id, inspection_id, equipment_id, description, severity, due_date, status) VALUES
(1,  3, 1,  'Отклонение угла PAPI',                    'major',    '2026-02-15', 'open'),
(2,  3, 3,  'Неисправность 2 огней ALS',               'critical', '2026-01-30', 'overdue'),
(3,  5, 6,  'Повышенный износ линз',                   'minor',    '2026-03-01', 'open'),
(4,  5, 7,  'Нет резервного питания ALS',              'critical', '2026-02-01', 'overdue'),
(5,  9, 13, 'Повреждение кабеля подхода',              'major',    '2026-02-20', 'in_progress'),
(6,  9, 12, 'Оборудование VASI выведено из эксплуатации', 'minor', NULL,        'closed'),
(7,  1, 1,  'Пыль на линзе PAPI',                      'minor',    '2025-11-01', 'closed'),
(8,  4, 8,  'Не работает один огонь TWY',              'major',    '2025-10-15', 'resolved'),
(9,  6, 9,  'Трещина на корпусе PAPI',                 'minor',    '2025-09-01', 'closed'),
(10, 8, 19, 'Неисправность REIL',                      'major',    '2025-08-01', 'closed'),
(11, 10, 15, 'Замечание по креплению',                 'minor',    '2025-07-01', 'closed'),
(12, 2, 2,  'Нет замечаний',                           'minor',    NULL,        'closed'),
(13, 3, 4,  'Неисправность REIL',                      'major',    '2026-02-10', 'open'),
(14, 5, 8,  'Не работает два огня TWY',                'major',    '2026-02-25', 'in_progress'),
(15, 9, 14, 'Повреждён кабель TWY',                    'critical', '2026-01-20', 'overdue'),
(16, 1, 5,  'Незначительное замечание по RWY',         'minor',    '2025-11-15', 'closed'),
(17, 4, 7,  'Пыль на линзах ALS',                      'minor',    '2025-10-20', 'resolved'),
(18, 10, 16, 'Незначительное замечание по ALS',        'minor',    '2025-07-10', 'closed');
SET IDENTITY_INSERT nonconformity OFF;
GO

ENABLE TRIGGER trg_inspection_active_check ON inspection;
ENABLE TRIGGER trg_certificate_status_history ON certificate;
ENABLE TRIGGER trg_certificate_issue_check ON certificate;
ENABLE TRIGGER trg_certificate_open_critical_check ON certificate;
ENABLE TRIGGER trg_nonconformity_status_history ON nonconformity;
GO