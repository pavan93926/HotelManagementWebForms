using System;
using System.Data.SqlClient;
using System.Configuration;

namespace HotelManagementWebForms.Pages
{
    public partial class HotelRegistration : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string room = rbDelux.Checked ? "Delux" : "Ordinary";

            string amenities = "";
            if (chkAC.Checked) amenities += "AC ";
            if (chkComp.Checked) amenities += "Computer ";

            string cs = ConfigurationManager.ConnectionStrings["HotelDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"INSERT INTO HotelRegistration
                                (Username, RoomType, Amenities)
                                VALUES (@un, @rt, @am)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@un", Session["username"].ToString());
                cmd.Parameters.AddWithValue("@rt", room);
                cmd.Parameters.AddWithValue("@am", amenities);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("HotelDetails.aspx");
        }
    }
}
