<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InspectionEdit.aspx.cs" Inherits="ArmInspector.InspectionEdit" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Проверка</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2><asp:Literal ID="litTitle" runat="server" Text="Новая проверка" /></h2>
    <asp:ValidationSummary ID="vs" runat="server" CssClass="alert alert-danger" />

    <div class="mb-3">
        <label>Аэродром</label>
        <asp:DropDownList ID="ddlAerodrome" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Инспектор</label>
        <asp:DropDownList ID="ddlInspector" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Дата проверки</label>
        <asp:TextBox ID="txtDate" runat="server" TextMode="Date" CssClass="form-control" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDate"
            ErrorMessage="Укажите дату" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Тип проверки</label>
        <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control">
            <asp:ListItem>initial</asp:ListItem>
            <asp:ListItem>periodic</asp:ListItem>
            <asp:ListItem>unscheduled</asp:ListItem>
            <asp:ListItem>follow_up</asp:ListItem>
        </asp:DropDownList>
    </div>
    <div class="mb-3">
        <label>Результат</label>
        <asp:DropDownList ID="ddlResult" runat="server" CssClass="form-control">
            <asp:ListItem Value="">(не указан)</asp:ListItem>
            <asp:ListItem>compliant</asp:ListItem>
            <asp:ListItem>non_compliant</asp:ListItem>
            <asp:ListItem>pending</asp:ListItem>
        </asp:DropDownList>
    </div>
    <div class="mb-3">
        <label>Примечание</label>
        <asp:TextBox ID="txtNote" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
    </div>

    <asp:Button ID="btnSave" runat="server" Text="Сохранить"
        CssClass="btn btn-success" OnClick="btnSave_Click" />
    <a href="Inspections.aspx" class="btn btn-secondary">Назад</a>
</form>
</body>
</html>