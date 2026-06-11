using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Practice_1
{
    public partial class availableProd : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=146.230.177.46\\;Initial Catalog=G17Wst2024;User ID=G17Wst2024;Password=5266w");

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string userName = Session["UserName"] as string;

                if (!string.IsNullOrEmpty(userName))
                {
                    LabelWelcome.Text = $"Welcome, {userName}. Click the button to view available products.";
                }
                else
                {
                    LabelWelcome.Text = "Welcome, Please log in to view available products.";
                }
            }
        }

        protected void ButtonFetch_Click(object sender, EventArgs e)
        {
            string query = "SELECT * FROM PRODUCT";

            using (con)
            {
                SqlCommand cmd = new SqlCommand(query, con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    con.Open();
                    da.Fill(dt);
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
                catch (Exception ex)
                {
                    Response.Write("Error: " + ex.Message);
                }
            }
        }
    }
}
