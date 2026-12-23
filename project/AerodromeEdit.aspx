<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AerodromeEdit.aspx.cs" Inherits="ArmInspector.AerodromeEdit" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Аэродром</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2><asp:Literal ID="litTitle" runat="server" Text="Новый аэродром" /></h2>

    <asp:ValidationSummary ID="vs" runat="server" CssClass="alert alert-danger" />

    <div class="mb-3">
        <label>Название</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName"
            ErrorMessage="Введите название" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>ICAO (4 буквы)</label>
        <asp:TextBox ID="txtIcao" runat="server" CssClass="form-control" MaxLength="4" />
        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtIcao"
            ValidationExpression="^[A-Za-z]{4}$"
            ErrorMessage="ICAO должен состоять из 4 букв" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Местоположение</label>
        <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Категория</label>
        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
            <asp:ListItem>I</asp:ListItem>
            <asp:ListItem>II</asp:ListItem>
            <asp:ListItem>III</asp:ListItem>
            <asp:ListItem>IIIA</asp:ListItem>
            <asp:ListItem>IIIB</asp:ListItem>
        </asp:DropDownList>
    </div>
    <div class="mb-3">
        <asp:CheckBox ID="chkActive" runat="server" Text="Активен" Checked="true" />
    </div>

    <asp:Button ID="btnSave" runat="server" Text="Сохранить"
                CssClass="btn btn-success" OnClick="btnSave_Click" />
    <a href="Aerodromes.aspx" class="btn btn-secondary">Назад</a>
</form>
</body>
</html>