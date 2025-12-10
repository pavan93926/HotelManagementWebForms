<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HotelDetails.aspx.cs" Inherits="HotelManagementWebForms.Pages.HotelDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
   <title>Hotel Details</title>
    <link href="~/Styles/site.css" rel="stylesheet" />

</head>
<body>
<form runat="server">

    <h2>
        <asp:Label ID="lblWelcome" runat="server"></asp:Label>
    </h2>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true"></asp:GridView>

</form>
</body>
</html>