<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Equipment.aspx.cs" Inherits="ArmInspector.Equipment" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Оборудование ССО</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2>Оборудование ССО</h2>

    <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block" Visible="false" />

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:DropDownList ID="ddlAerodrome" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed" />
        </div>
        <div class="col-md-3">
            <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                <asp:ListItem Value="">Все типы</asp:ListItem>
                <asp:ListItem>PAPI</asp:ListItem>
                <asp:ListItem>VASI</asp:ListItem>
                <asp:ListItem>ALS</asp:ListItem>
                <asp:ListItem>REIL</asp:ListItem>
                <asp:ListItem>APPROACH_LIGHTING</asp:ListItem>
                <asp:ListItem>RUNWAY_LIGHTING</asp:ListItem>
                <asp:ListItem>TAXIWAY_LIGHTING</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnRefresh" runat="server" Text="Обновить"
                CssClass="btn btn-primary" OnClick="Filter_Changed" />
        </div>
        <div class="col-md-2">
            <a href="EquipmentEdit.aspx" class="btn btn-success">Добавить</a>
        </div>
    </div>

    <asp:GridView ID="gvEquipment" runat="server" CssClass="table table-striped"
        AutoGenerateColumns="false" DataKeyNames="id" OnRowCommand="gv_RowCommand">
        <Columns>
            <asp:BoundField DataField="aerodrome_name" HeaderText="Аэродром" />
            <asp:BoundField DataField="designation" HeaderText="Обозначение" />
            <asp:BoundField DataField="equipment_type" HeaderText="Тип" />
            <asp:BoundField DataField="manufacturer" HeaderText="Производитель" />
            <asp:BoundField DataField="status" HeaderText="Статус" />
            <asp:TemplateField HeaderText="Действия">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="EditRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-primary">Редактировать</asp:LinkButton>

                    <asp:LinkButton runat="server" CommandName="DeleteRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-danger"
                        OnClientClick="return confirm('Удалить оборудование?');">Удалить</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <a href="Default.aspx" class="btn btn-secondary mt-3">На главную</a>
</form>
</body>
</html>