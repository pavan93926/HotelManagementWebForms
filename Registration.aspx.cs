using System;
using System.Data.SqlClient;
using System.Configuration;

namespace HotelManagementWebForms.Pages
{
    public partial class Registration : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMsg.Text = "Passwords do not match!";
                return;
            }

            string gender = rbMale.Checked ? "Male" : "Female";

            string languages = "";
            if (chkEng.Checked) languages += "English ";
            if (chkTel.Checked) languages += "Telugu ";
            if (chkHin.Checked) languages += "Hindi ";

            string cs = ConfigurationManager.ConnectionStrings["HotelDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"INSERT INTO Users
                                 (FirstName, LastName, Username, Gender, Password, Email, Phone, Address, Age, Languages, Country)
                                 VALUES (@fn, @ln, @un, @gen, @pwd, @em, @ph, @addr, @age, @lang, @cty)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@fn", txtFirstName.Text);
                cmd.Parameters.AddWithValue("@ln", txtLastName.Text);
                cmd.Parameters.AddWithValue("@un", txtUsername.Text);
                cmd.Parameters.AddWithValue("@gen", gender);
                cmd.Parameters.AddWithValue("@pwd", txtPassword.Text);
                cmd.Parameters.AddWithValue("@em", txtEmail.Text);
                cmd.Parameters.AddWithValue("@ph", txtPhone.Text);
                cmd.Parameters.AddWithValue("@addr", txtAddress.Text);
                cmd.Parameters.AddWithValue("@age", txtAge.Text);
                cmd.Parameters.AddWithValue("@lang", languages);
                cmd.Parameters.AddWithValue("@cty", ddlCountry.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("RegistrationSuccess.aspx");
        }
    }
}
