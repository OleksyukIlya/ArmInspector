<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Aerodromes.aspx.cs" Inherits="ArmInspector.Aerodromes" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Аэродромы</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2>Аэродромы</h2>
    <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block" Visible="false" />
    <div class="row mb-3">
        <div class="col-md-4">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                         placeholder="Поиск по названию или ICAO" AutoPostBack="true"
                         OnTextChanged="txtSearch_TextChanged" />
        </div>
        <div class="col-md-3">
            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"
                              AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                <asp:ListItem Value="">Все категории</asp:ListItem>
                <asp:ListItem>I</asp:ListItem>
                <asp:ListItem>II</asp:ListItem>
                <asp:ListItem>III</asp:ListItem>
                <asp:ListItem>IIIA</asp:ListItem>
                <asp:ListItem>IIIB</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnRefresh" runat="server" Text="Обновить"
                        CssClass="btn btn-primary" OnClick="btnRefresh_Click" />
        </div>
        <div class="col-md-3">
            <a href="AerodromeEdit.aspx" class="btn btn-success">Добавить</a>
        </div>
    </div>

    <asp:GridView ID="gvAerodromes" runat="server" CssClass="table table-striped"
                  AutoGenerateColumns="false" DataKeyNames="id"
                  OnRowCommand="gvAerodromes_RowCommand">
        <Columns>
            <asp:BoundField DataField="name" HeaderText="Название" />
            <asp:BoundField DataField="icao_code" HeaderText="ICAO" />
            <asp:BoundField DataField="category" HeaderText="Категория" />
            <asp:CheckBoxField DataField="is_active" HeaderText="Активен" ReadOnly="true" />
       <asp:TemplateField HeaderText="Действия">
    <ItemTemplate>
        <asp:LinkButton runat="server" CommandName="EditRow"
            CommandArgument='<%# Eval("id") %>'
            CssClass="btn btn-sm btn-outline-primary">Редактировать</asp:LinkButton>

        <asp:LinkButton runat="server" CommandName="DeleteRow"
            CommandArgument='<%# Eval("id") %>'
            CssClass="btn btn-sm btn-outline-danger"
            OnClientClick="return confirm('Удалить аэродром?');">Удалить</asp:LinkButton>
    </ItemTemplate>
</asp:TemplateField>
        </Columns>
    </asp:GridView>

    <a href="Default.aspx" class="btn btn-secondary mt-3">На главную</a>
</form>
</body>
</html>