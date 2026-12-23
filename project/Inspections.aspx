<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Inspections.aspx.cs" Inherits="ArmInspector.Inspections" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Проверки</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2>Проверки</h2>
    <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block" Visible="false" />

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:DropDownList ID="ddlAerodrome" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed" />
        </div>
        <div class="col-md-3">
            <asp:DropDownList ID="ddlResult" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                <asp:ListItem Value="">Все результаты</asp:ListItem>
                <asp:ListItem>compliant</asp:ListItem>
                <asp:ListItem>non_compliant</asp:ListItem>
                <asp:ListItem>pending</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnRefresh" runat="server" Text="Обновить"
                CssClass="btn btn-primary" OnClick="Filter_Changed" />
        </div>
        <div class="col-md-2">
            <a href="InspectionEdit.aspx" class="btn btn-success">Добавить</a>
        </div>
    </div>

    <asp:GridView ID="gvInspections" runat="server" CssClass="table table-striped"
        AutoGenerateColumns="false" DataKeyNames="id" OnRowCommand="gv_RowCommand">
        <Columns>
            <asp:BoundField DataField="inspection_date" HeaderText="Дата" DataFormatString="{0:yyyy-MM-dd}" />
            <asp:BoundField DataField="aerodrome_name" HeaderText="Аэродром" />
            <asp:BoundField DataField="inspector_name" HeaderText="Инспектор" />
            <asp:BoundField DataField="inspection_type" HeaderText="Тип" />
            <asp:BoundField DataField="result" HeaderText="Результат" />
            <asp:TemplateField HeaderText="Действия">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="EditRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-primary">Редактировать</asp:LinkButton>
                    <asp:LinkButton runat="server" CommandName="DeleteRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-danger"
                        OnClientClick="return confirm('Удалить проверку?');">Удалить</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <a href="Default.aspx" class="btn btn-secondary mt-3">На главную</a>
</form>
</body>
</html>