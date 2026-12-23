<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CertificateEdit.aspx.cs" Inherits="ArmInspector.CertificateEdit" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Сертификат</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2><asp:Literal ID="litTitle" runat="server" Text="Новый сертификат" /></h2>
    <asp:ValidationSummary ID="vs" runat="server" CssClass="alert alert-danger" />

    <div class="mb-3">
        <label>Номер сертификата</label>
        <asp:TextBox ID="txtNumber" runat="server" CssClass="form-control" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNumber"
            ErrorMessage="Введите номер" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Проверка (только compliant)</label>
        <asp:DropDownList ID="ddlInspection" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Дата выдачи</label>
        <asp:TextBox ID="txtIssue" runat="server" TextMode="Date" CssClass="form-control" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtIssue"
            ErrorMessage="Укажите дату выдачи" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Дата окончания</label>
        <asp:TextBox ID="txtExpiry" runat="server" TextMode="Date" CssClass="form-control" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtExpiry"
            ErrorMessage="Укажите дату окончания" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Статус</label>
        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
            <asp:ListItem>draft</asp:ListItem>
            <asp:ListItem>submitted</asp:ListItem>
            <asp:ListItem>under_review</asp:ListItem>
            <asp:ListItem>issued</asp:ListItem>
            <asp:ListItem>suspended</asp:ListItem>
            <asp:ListItem>expired</asp:ListItem>
            <asp:ListItem>revoked</asp:ListItem>
            <asp:ListItem>rejected</asp:ListItem>
            <asp:ListItem>cancelled</asp:ListItem>
        </asp:DropDownList>
    </div>

    <asp:Button ID="btnSave" runat="server" Text="Сохранить"
        CssClass="btn btn-success" OnClick="btnSave_Click" />
    <a href="Certificates.aspx" class="btn btn-secondary">Назад</a>
</form>
</body>
</html>