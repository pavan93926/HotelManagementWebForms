using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace HotelManagementWebForms.Pages
{
    public partial class HotelDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblWelcome.Text = "Welcome " + Session["username"].ToString();
                LoadData();
            }
        }

        void LoadData()
        {
            string cs = ConfigurationManager.ConnectionStrings["HotelDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM HotelRegistration WHERE Username=@un";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@un", Session["username"].ToString());

                con.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
    }
}
