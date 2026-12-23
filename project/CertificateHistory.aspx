<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CertificateHistory.aspx.cs" Inherits="ArmInspector.CertificateHistory" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>История сертификата</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-3">
    <h2>История статусов сертификата</h2>

    <asp:GridView ID="gvHistory" runat="server" CssClass="table table-striped"
        AutoGenerateColumns="false" EmptyDataText="История пока пуста">
        <Columns>
            <asp:BoundField DataField="changed_at" HeaderText="Дата" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
            <asp:BoundField DataField="old_status" HeaderText="Было" />
            <asp:BoundField DataField="new_status" HeaderText="Стало" />
            <asp:BoundField DataField="comment" HeaderText="Комментарий" />
        </Columns>
    </asp:GridView>

    <a href="Certificates.aspx" class="btn btn-secondary mt-3">Назад к сертификатам</a>
</form>
</body>
</html>