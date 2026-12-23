<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InspectorEdit.aspx.cs" Inherits="ArmInspector.InspectorEdit" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Инспектор</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2><asp:Literal ID="litTitle" runat="server" Text="Новый инспектор" /></h2>
    <asp:ValidationSummary ID="vs" runat="server" CssClass="alert alert-danger" />

    <div class="mb-3">
        <label>ФИО</label>
        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtFullName"
            ErrorMessage="Введите ФИО" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail"
            ErrorMessage="Введите email" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Номер удостоверения</label>
        <asp:TextBox ID="txtCertNumber" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <asp:CheckBox ID="chkActive" runat="server" Text="Активен" Checked="true" />
    </div>

    <asp:Button ID="btnSave" runat="server" Text="Сохранить"
        CssClass="btn btn-success" OnClick="btnSave_Click" />
    <a href="Inspectors.aspx" class="btn btn-secondary">Назад</a>
</form>
</body>
</html>