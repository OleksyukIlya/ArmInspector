<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NonconformityEdit.aspx.cs" Inherits="ArmInspector.NonconformityEdit" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Несоответствие</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2><asp:Literal ID="litTitle" runat="server" Text="Новое несоответствие" /></h2>
    <asp:ValidationSummary ID="vs" runat="server" CssClass="alert alert-danger" />

    <div class="mb-3">
        <label>Проверка</label>
        <asp:DropDownList ID="ddlInspection" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Оборудование (необязательно)</label>
        <asp:DropDownList ID="ddlEquipment" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Описание</label>
        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDescription"
            ErrorMessage="Введите описание" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Критичность</label>
        <asp:DropDownList ID="ddlSeverity" runat="server" CssClass="form-control">
            <asp:ListItem>critical</asp:ListItem>
            <asp:ListItem>major</asp:ListItem>
            <asp:ListItem>minor</asp:ListItem>
        </asp:DropDownList>
    </div>
    <div class="mb-3">
        <label>Срок устранения (для critical обязателен)</label>
        <asp:TextBox ID="txtDueDate" runat="server" TextMode="Date" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Статус</label>
        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
            <asp:ListItem>open</asp:ListItem>
            <asp:ListItem>in_progress</asp:ListItem>
            <asp:ListItem>resolved</asp:ListItem>
            <asp:ListItem>closed</asp:ListItem>
            <asp:ListItem>overdue</asp:ListItem>
        </asp:DropDownList>
    </div>

    <asp:Button ID="btnSave" runat="server" Text="Сохранить"
        CssClass="btn btn-success" OnClick="btnSave_Click" />
    <a href="Nonconformities.aspx" class="btn btn-secondary">Назад</a>
</form>
</body>
</html>