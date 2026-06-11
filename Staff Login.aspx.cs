using System;
using System.Data.SqlClient;

namespace Practice_1
{
    public partial class Staff_Login : System.Web.UI.Page
    {

        SqlConnection con = new SqlConnection("Data Source=146.230.177.46\\;Initial Catalog=G17Wst2024;User ID=G17Wst2024;Password=5266w");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                con.Open();
                string Loginquery = "SELECT COUNT(*) FROM EMPLOYEE WHERE Employee_ID=@Employee_ID AND Employee_Password=@Password";
                string EmployeeNameQuery = "SELECT Employee_Name FROM EMPLOYEE WHERE Employee_ID=@Employee_ID AND Employee_Password=@Password";
                string EmployeePositionQuery = "SELECT Employee_Position FROM EMPLOYEE WHERE Employee_ID=@Employee_ID AND Employee_Password=@Password";
                SqlCommand cmd = new SqlCommand(Loginquery, con);
                SqlCommand cmdName = new SqlCommand(EmployeeNameQuery, con);
                SqlCommand cmdPosition = new SqlCommand(EmployeePositionQuery, con);



                cmd.Parameters.AddWithValue("@Employee_ID", Textbox1.Text);
                cmd.Parameters.AddWithValue("@Password", Textbox2.Text);
                cmdName.Parameters.AddWithValue("@Employee_ID", Textbox1.Text);
                cmdName.Parameters.AddWithValue("@Password", Textbox2.Text);
                cmdPosition.Parameters.AddWithValue("@Employee_ID", Textbox1.Text);
                cmdPosition.Parameters.AddWithValue("@Password", Textbox2.Text);


                string employeeName = cmdName.ExecuteScalar().ToString();
                string employeePostion = cmdPosition.ExecuteScalar().ToString();
                int count = (int)cmd.ExecuteScalar();
                con.Close();

                if (count > 0)
                {
                    //DisplayEmployeeInfo(TextBox1.Text);
                    //Response.Redirect("availableProd.aspx");
                    Session["Employee_Name"] = employeeName;
                    Session["Employee_Position"] = employeePostion;

                    Session["role"] = employeePostion;

                    Response.Redirect("Home.aspx");
                }

                else
                {
                    //Login failed
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Login error: Invalid username or password.');", true);
                    // Response.Write("<script>alert('login error');<script>");
                }

            }

            catch (Exception ex)
            {
                // Log the exception
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('An error occurred: {ex.Message}');", true);
            }
        }
    }
}