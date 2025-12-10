<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/MasterPages/Site.Master"
AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="HotelManagementWebForms.Pages.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<h1 style="color:white; text-align:center; margin-bottom:40px;">
    Welcome to Hotel Management System
</h1>

<div class="card-container">

    <div class="card" onclick="location.href='Registration.aspx'">
        <img src="~/Images/register.png" />
        <h3>User Registration</h3>
    </div>

    <div class="card" onclick="location.href='Login.aspx'">
        <img src="~/Images/login.png" />
        <h3>User Login</h3>
    </div>

    <div class="card" onclick="location.href='HotelRegistration.aspx'">
        <img src="~/Images/hotel.png" />
        <h3>Hotel Registration</h3>
    </div>

</div>

</asp:Content>
