<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="ArmInspector.Reports" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Отчёты R1–R3</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2>Отчёты R1–R3</h2>

    <div class="row mb-3">
        <div class="col-md-4">
            <asp:DropDownList ID="ddlReport" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="ddlReport_Changed">
                <asp:ListItem Value="R1">R1 — Оперативный</asp:ListItem>
                <asp:ListItem Value="R2">R2 — Сводный</asp:ListItem>
                <asp:ListItem Value="R3">R3 — Проблемный</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnRun" runat="server" Text="Сформировать"
                CssClass="btn btn-primary" OnClick="btnRun_Click" />
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnCsv" runat="server" Text="Экспорт CSV"
                CssClass="btn btn-outline-success" OnClick="btnCsv_Click" />
        </div>
    </div>

    <asp:Panel ID="pnlParams" runat="server" CssClass="card card-body mb-3">
        <asp:Panel ID="pnlR1" runat="server">
            Статус:
            <asp:DropDownList ID="ddlR1Status" runat="server" CssClass="form-control d-inline-block w-auto">
                <asp:ListItem Value="">(по умолчанию: активные)</asp:ListItem>
                <asp:ListItem>submitted</asp:ListItem>
                <asp:ListItem>under_review</asp:ListItem>
                <asp:ListItem>issued</asp:ListItem>
                <asp:ListItem>suspended</asp:ListItem>
            </asp:DropDownList>
            Инспектор:
            <asp:DropDownList ID="ddlR1Inspector" runat="server" CssClass="form-control d-inline-block w-auto" />
        </asp:Panel>

        <asp:Panel ID="pnlR2" runat="server" Visible="false">
            С: <asp:TextBox ID="txtFrom" runat="server" TextMode="Date" CssClass="form-control d-inline-block w-auto" />
            По: <asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="form-control d-inline-block w-auto" />
            Категория:
            <asp:DropDownList ID="ddlR2Category" runat="server" CssClass="form-control d-inline-block w-auto">
                <asp:ListItem Value="">(любая)</asp:ListItem>
                <asp:ListItem>I</asp:ListItem>
                <asp:ListItem>II</asp:ListItem>
                <asp:ListItem>III</asp:ListItem>
                <asp:ListItem>IIIA</asp:ListItem>
                <asp:ListItem>IIIB</asp:ListItem>
            </asp:DropDownList>
            Мин. проверок:
            <asp:TextBox ID="txtMinCount" runat="server" Text="1" CssClass="form-control d-inline-block w-auto" />
        </asp:Panel>

        <asp:Panel ID="pnlR3" runat="server" Visible="false">
            Контрольная дата:
            <asp:TextBox ID="txtControl" runat="server" TextMode="Date" CssClass="form-control d-inline-block w-auto" />
            Порог (1–365):
            <asp:TextBox ID="txtThreshold" runat="server" Text="30" CssClass="form-control d-inline-block w-auto" />
            Критичность:
            <asp:DropDownList ID="ddlSeverity" runat="server" CssClass="form-control d-inline-block w-auto">
                <asp:ListItem Value="">(любая)</asp:ListItem>
                <asp:ListItem>critical</asp:ListItem>
                <asp:ListItem>major</asp:ListItem>
                <asp:ListItem>minor</asp:ListItem>
            </asp:DropDownList>
        </asp:Panel>
    </asp:Panel>

    <asp:Label ID="lblEmpty" runat="server" CssClass="alert alert-warning d-block" Visible="false" />

    <asp:GridView ID="gvReport" runat="server" CssClass="table table-striped table-sm"
        AutoGenerateColumns="true" />

    <a href="Default.aspx" class="btn btn-secondary mt-3">На главную</a>
</form>
</body>
</html>