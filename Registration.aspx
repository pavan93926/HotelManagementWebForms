<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="HotelManagementWebForms.Pages.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Registration</title>
    <link href="~/Styles/site.css" rel="stylesheet" />

</head>
<body>
    <h1 class="pav-cen">PAVAN 5STAR HOTEL</h1>
    <h2 class="pav-cen">WELCOME........!</h2>s
    <form id="form1" runat="server">
        <h2>User Registration</h2>

        First Name:
        <asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox><br /><br />

        Last Name:
        <asp:TextBox ID="txtLastName" runat="server"></asp:TextBox><br /><br />

        Username:
        <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox><br /><br />

        Gender:
        <asp:RadioButton ID="rbMale" runat="server" GroupName="gender" Text="Male" />
        <asp:RadioButton ID="rbFemale" runat="server" GroupName="gender" Text="Female" /><br /><br />

        Password:
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox><br /><br />

        Confirm Password:
        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"></asp:TextBox><br /><br />

        Email:
        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox><br /><br />

        Phone:
        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox><br /><br />

        Address:
        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine"></asp:TextBox><br /><br />

        Age:
        <asp:TextBox ID="txtAge" runat="server"></asp:TextBox><br /><br />

        Languages Known:
        <asp:CheckBox ID="chkEng" runat="server" Text="English" />
        <asp:CheckBox ID="chkTel" runat="server" Text="Telugu" />
        <asp:CheckBox ID="chkHin" runat="server" Text="Hindi" /><br /><br />

        Country:
        <asp:DropDownList ID="ddlCountry" runat="server">
            <asp:ListItem>India</asp:ListItem>
            <asp:ListItem>USA</asp:ListItem>
            <asp:ListItem>UK</asp:ListItem>
        </asp:DropDownList><br /><br />

        <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label><br /><br />

        <asp:Button ID="btnRegister" runat="server" Text="Register"
            OnClick="btnRegister_Click" />

    </form>
</body>
</html>