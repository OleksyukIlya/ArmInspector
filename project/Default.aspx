<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ArmInspector._Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>АРМ инспектора ССО</title>
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
</head>
<body>
<form id="form1" runat="server" class="container mt-4">
    <h1>АРМ инспектора по сертификации ССО аэродрома</h1>

    <div class="list-group mt-4">
        <a href="Aerodromes.aspx"      class="list-group-item list-group-item-action">Аэродромы</a>
        <a href="Equipment.aspx"       class="list-group-item list-group-item-action">Оборудование ССО</a>
        <a href="Inspectors.aspx"      class="list-group-item list-group-item-action">Инспекторы</a>
        <a href="Inspections.aspx"     class="list-group-item list-group-item-action">Проверки</a>
        <a href="Certificates.aspx"    class="list-group-item list-group-item-action">Сертификаты</a>
        <a href="Nonconformities.aspx" class="list-group-item list-group-item-action">Несоответствия</a>
        <a href="Reports.aspx"         class="list-group-item list-group-item-action">Отчёты R1–R3</a>
    </div>
</form>
</body>
</html>