using System;

namespace HotelManagementWebForms.Pages
{
    public partial class RegistrationSuccess : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
    }
}
