<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EquipmentEdit.aspx.cs" Inherits="ArmInspector.EquipmentEdit" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Оборудование ССО</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2><asp:Literal ID="litTitle" runat="server" Text="Новое оборудование" /></h2>

    <asp:ValidationSummary ID="vs" runat="server" CssClass="alert alert-danger" />

    <div class="mb-3">
        <label>Аэродром</label>
        <asp:DropDownList ID="ddlAerodrome" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Тип ССО</label>
        <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control">
            <asp:ListItem>PAPI</asp:ListItem>
            <asp:ListItem>VASI</asp:ListItem>
            <asp:ListItem>ALS</asp:ListItem>
            <asp:ListItem>REIL</asp:ListItem>
            <asp:ListItem>APPROACH_LIGHTING</asp:ListItem>
            <asp:ListItem>RUNWAY_LIGHTING</asp:ListItem>
            <asp:ListItem>TAXIWAY_LIGHTING</asp:ListItem>
        </asp:DropDownList>
    </div>
    <div class="mb-3">
        <label>Обозначение</label>
        <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDesignation"
            ErrorMessage="Введите обозначение" CssClass="text-danger" />
    </div>
    <div class="mb-3">
        <label>Производитель</label>
        <asp:TextBox ID="txtManufacturer" runat="server" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Дата установки</label>
        <asp:TextBox ID="txtInstallDate" runat="server" TextMode="Date" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Дата последней калибровки</label>
        <asp:TextBox ID="txtCalibrationDate" runat="server" TextMode="Date" CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label>Статус</label>
        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
            <asp:ListItem>operational</asp:ListItem>
            <asp:ListItem>maintenance</asp:ListItem>
            <asp:ListItem>decommissioned</asp:ListItem>
        </asp:DropDownList>
    </div>

    <asp:Button ID="btnSave" runat="server" Text="Сохранить"
                CssClass="btn btn-success" OnClick="btnSave_Click" />
    <a href="Equipment.aspx" class="btn btn-secondary">Назад</a>
</form>
</body>
</html>