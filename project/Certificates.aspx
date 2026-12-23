<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Certificates.aspx.cs" Inherits="ArmInspector.Certificates" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Сертификаты</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2>Сертификаты</h2>
    <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block" Visible="false" />

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control"
                AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                <asp:ListItem Value="">Все статусы</asp:ListItem>
                <asp:ListItem>draft</asp:ListItem>
                <asp:ListItem>submitted</asp:ListItem>
                <asp:ListItem>under_review</asp:ListItem>
                <asp:ListItem>issued</asp:ListItem>
                <asp:ListItem>suspended</asp:ListItem>
                <asp:ListItem>expired</asp:ListItem>
                <asp:ListItem>revoked</asp:ListItem>
                <asp:ListItem>rejected</asp:ListItem>
                <asp:ListItem>cancelled</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="col-md-2">
            <asp:Button ID="btnRefresh" runat="server" Text="Обновить"
                CssClass="btn btn-primary" OnClick="Filter_Changed" />
        </div>
        <div class="col-md-2">
            <a href="CertificateEdit.aspx" class="btn btn-success">Добавить</a>
        </div>
    </div>

    <asp:GridView ID="gvCertificates" runat="server" CssClass="table table-striped"
        AutoGenerateColumns="false" DataKeyNames="id" OnRowCommand="gv_RowCommand">
        <Columns>
            <asp:BoundField DataField="certificate_number" HeaderText="Номер" />
            <asp:BoundField DataField="aerodrome_name" HeaderText="Аэродром" />
            <asp:BoundField DataField="inspector_name" HeaderText="Инспектор" />
            <asp:BoundField DataField="status" HeaderText="Статус" />
            <asp:BoundField DataField="issue_date" HeaderText="Выдан" DataFormatString="{0:yyyy-MM-dd}" />
            <asp:BoundField DataField="expiry_date" HeaderText="Истекает" DataFormatString="{0:yyyy-MM-dd}" />
            <asp:TemplateField HeaderText="Действия">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="EditRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-primary">Редактировать</asp:LinkButton>
                    <a href='CertificateHistory.aspx?id=<%# Eval("id") %>'
                       class="btn btn-sm btn-outline-secondary">История</a>
                    <asp:LinkButton runat="server" CommandName="DeleteRow"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-danger"
                        OnClientClick="return confirm('Удалить сертификат?');">Удалить</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <a href="Default.aspx" class="btn btn-secondary mt-3">На главную</a>
</form>
</body>
</html>