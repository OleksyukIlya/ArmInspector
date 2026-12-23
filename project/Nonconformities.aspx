<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Nonconformities.aspx.cs" Inherits="ArmInspector.Nonconformities" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Несоответствия</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2>Несоответствия</h2>
    <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block" Visible="false" />

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:DropDownList ID="ddlSeverity" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                <asp:ListItem Value="">Все критичности</asp:ListItem>
                <asp:ListItem>critical</asp:ListItem>
                <asp:ListItem>major</asp:ListItem>
                <asp:ListItem>minor</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="col-md-3">
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                <asp:ListItem Value="">Все статусы</asp:ListItem>
                <asp:ListItem>open</asp:ListItem>
                <asp:ListItem>in_progress</asp:ListItem>
                <asp:ListItem>resolved</asp:ListItem>
                <asp:ListItem>closed</asp:ListItem>
                <asp:ListItem>overdue</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnRefresh" runat="server" Text="Обновить"
                CssClass="btn btn-primary" OnClick="Filter_Changed" />
        </div>
        <div class="col-md-2">
            <a href="NonconformityEdit.aspx" class="btn btn-success">Добавить</a>
        </div>
    </div>

    <asp:GridView ID="gvNonconformities" runat="server" CssClass="table table-striped"
        AutoGenerateColumns="false" DataKeyNames="id" OnRowCommand="gv_RowCommand">
        <Columns>
            <asp:BoundField DataField="aerodrome_name" HeaderText="Аэродром" />
            <asp:BoundField DataField="equipment" HeaderText="Оборудование" />
            <asp:BoundField DataField="description" HeaderText="Описание" />
            <asp:BoundField DataField="severity" HeaderText="Критичность" />
            <asp:BoundField DataField="due_date" HeaderText="Срок" DataFormatString="{0:yyyy-MM-dd}" />
            <asp:BoundField DataField="status" HeaderText="Статус" />
            <asp:TemplateField HeaderText="Действия">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="EditRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-primary">Редактировать</asp:LinkButton>
                    <asp:LinkButton runat="server" CommandName="DeleteRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-danger"
                        OnClientClick="return confirm('Удалить несоответствие?');">Удалить</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <a href="Default.aspx" class="btn btn-secondary mt-3">На главную</a>
</form>
</body>
</html>