<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Inspectors.aspx.cs" Inherits="ArmInspector.Inspectors" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Инспекторы</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2>Инспекторы</h2>
    <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block" Visible="false" />

    <div class="row mb-3">
        <div class="col-md-4">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                placeholder="Поиск по ФИО или email" AutoPostBack="true"
                OnTextChanged="Filter_Changed" />
        </div>
        <div class="col-md-3">
            <asp:CheckBox ID="chkOnlyActive" runat="server" Text="Только активные"
                AutoPostBack="true" OnCheckedChanged="Filter_Changed" />
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnRefresh" runat="server" Text="Обновить"
                CssClass="btn btn-primary" OnClick="Filter_Changed" />
        </div>
        <div class="col-md-3">
            <a href="InspectorEdit.aspx" class="btn btn-success">Добавить</a>
        </div>
    </div>

    <asp:GridView ID="gvInspectors" runat="server" CssClass="table table-striped"
        AutoGenerateColumns="false" DataKeyNames="id" OnRowCommand="gv_RowCommand">
        <Columns>
            <asp:BoundField DataField="full_name" HeaderText="ФИО" />
            <asp:BoundField DataField="email" HeaderText="Email" />
            <asp:BoundField DataField="certificate_number" HeaderText="Удостоверение" />
            <asp:CheckBoxField DataField="is_active" HeaderText="Активен" ReadOnly="true" />
            <asp:TemplateField HeaderText="Действия">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="EditRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-primary">Редактировать</asp:LinkButton>
                    <asp:LinkButton runat="server" CommandName="DeleteRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-danger"
                        OnClientClick="return confirm('Удалить инспектора?');">Удалить</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <a href="Default.aspx" class="btn btn-secondary mt-3">На главную</a>
</form>
</body>
</html>