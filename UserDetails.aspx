<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="HotelManagementWebForms.Pages.UserDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Details</title>
    <link href="~/Styles/site.css" rel="stylesheet" />

</head>
<body>
<form runat="server">
    <h2>Your Details</h2>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true"></asp:GridView><br />

    <asp:Button ID="btnHotel" runat="server" 
        Text="Click here for Hotel Registration"
        OnClick="btnHotel_Click" />

</form>
</body>
</html>