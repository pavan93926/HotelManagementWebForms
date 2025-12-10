<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HotelRegistration.aspx.cs" Inherits="HotelManagementWebForms.Pages.HotelRegistration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
     <title>Hotel Registration</title>
    <link href="~/Styles/site.css" rel="stylesheet" />

</head>
<body>
<form runat="server">
    <h2>Hotel Registration</h2>

    Room Type:
    <asp:RadioButton ID="rbDelux" runat="server" Text="Delux" GroupName="rt" />
    <asp:RadioButton ID="rbOrdinary" runat="server" Text="Ordinary" GroupName="rt" /><br /><br />

    Amenities:
    <asp:CheckBox ID="chkAC" runat="server" Text="AC" />
    <asp:CheckBox ID="chkComp" runat="server" Text="Computer" /><br /><br />

    <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" />
</form>
</body>
</html>
