using System;
using System.Data.SqlClient;

namespace Practice_1
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=146.230.177.46\\;Initial Catalog=G17Wst2024;User ID=G17Wst2024;Password=5266w");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("Signup.aspx");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                con.Open();
                string Loginquery = "SELECT COUNT(*) FROM CUSTOMER WHERE Customer_Email=@Customer_Email AND Customer_Password=@Password";
                SqlCommand cmd = new SqlCommand(Loginquery, con);

                cmd.Parameters.AddWithValue("@Customer_Email", Textbox1.Text);
                cmd.Parameters.AddWithValue("@Password", Textbox2.Text);
                Session.Add("Customer_Email", Textbox1.Text);
                int count = (int)cmd.ExecuteScalar();

                if (count > 0)
                {
                    // Query to get Customer_Name
                    string NameQuery = "SELECT Customer_Name FROM CUSTOMER WHERE Customer_Email=@Customer_Email";
                    string NameQuery2 = "SELECT Customer_Cellphone FROM CUSTOMER WHERE Customer_Email=@Customer_Email";
                    string IDQuery = "SELECT Customer_ID FROM CUSTOMER WHERE Customer_Email=@Customer_Email";
                    string LastSaleIDQuery = "SELECT MAX(Sale_ID) FROM SALE";



                    SqlCommand nameCmd = new SqlCommand(NameQuery, con);
                    SqlCommand IDCmd = new SqlCommand(IDQuery, con);
                    SqlCommand lastSaleIDCmd = new SqlCommand(LastSaleIDQuery, con);


                    nameCmd.Parameters.AddWithValue("@Customer_Email", Textbox1.Text);
                    IDCmd.Parameters.AddWithValue("@Customer_Email", Textbox1.Text);

                    string customerName = nameCmd.ExecuteScalar().ToString();

                    string customerID = IDCmd.ExecuteScalar().ToString();
                    int CustomerID = Convert.ToInt32(customerID);

                    string LastSaleID = lastSaleIDCmd.ExecuteScalar().ToString();

                    int currentSaleID = 0;
                    int lastSaleID;

                    if (Int32.TryParse(LastSaleID, out lastSaleID))
                    {
                        currentSaleID = lastSaleID + 1;
                    }
                    else
                    {
                        //Handle the case where LastSaleID is not a valid integer
                        Console.WriteLine("Invalid LastSaleID format.");
                    }

                    // Store customer name in session
                    Session["role"] = "user";  // Assign role
                    Session["Customer_Name"] = customerName;  // Store customer name in session
                    Session.Add("CustomerID", CustomerID);
                    Session.Add("CurrentSaleID", currentSaleID);

                    Response.Redirect("Products.aspx");
                }
                else
                {
                    // Login failed
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Login error: Invalid email or password.');", true);
                }
            }
            catch (Exception ex)
            {
                // Log the exception
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('An error occurred: {ex.Message}');", true);
            }
            finally
            {
                con.Close();
            }
        }
    }
}