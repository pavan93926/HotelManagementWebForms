<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrationSuccess.aspx.cs" Inherits="HotelManagementWebForms.Pages.RegistrationSuccess" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration Success</title>
    <link href="~/Styles/site.css" rel="stylesheet" />

</head>
<body>
    <form runat="server">
        <h2>Registration Successful!</h2>

        <asp:Button ID="btnLogin" runat="server" Text="Go to Login"
            OnClick="btnLogin_Click" />
    </form>
</body>
</html>