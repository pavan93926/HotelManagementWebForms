<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="HotelManagementWebForms.Pages.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Login</title>
    <link href="~/Styles/site.css" rel="stylesheet" />

</head>
<body>
<form runat="server">
    <h2>User Login</h2>

    Username:
    <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox><br /><br />

    Password:
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox><br /><br />

    <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label><br /><br />

    <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />

</form>
</body>
</html>
