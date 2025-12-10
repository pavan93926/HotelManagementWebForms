using System;
using System.Data.SqlClient;
using System.Configuration;

namespace HotelManagementWebForms.Pages
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["HotelDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT Password FROM Users WHERE Username=@un";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@un", txtUsername.Text);

                con.Open();
                object result = cmd.ExecuteScalar();

                if (result == null)
                {
                    lblMsg.Text = "Invalid username!";
                    return;
                }

                if (result.ToString() == txtPassword.Text)
                {
                    Session["username"] = txtUsername.Text;
                    Response.Redirect("UserDetails.aspx");
                }
                else
                {
                    lblMsg.Text = "Incorrect password!";
                }
            }
        }
    }
}
