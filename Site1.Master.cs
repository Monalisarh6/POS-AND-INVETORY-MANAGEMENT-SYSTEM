using System;

namespace Practice_1
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["role"] == null)
                {
                    Linkbutton1.Visible = true; //signup link button
                    Linkbutton2.Visible = true; //login link button

                    Linkbutton3.Visible = false; //logout link button
                    Linkbutton4.Visible = false; //hello user button
                    Linkbutton5.Visible = false; //customer cart button
                    Linkbutton6.Visible = false; //products button
                    Linkbutton7.Visible = false; //profile button
                }

                else if (Session["role"].ToString() == "user") // Session["role"] is "user"
                {
                    Linkbutton1.Visible = false;  // Hide Sign Up button
                    Linkbutton2.Visible = false;  // Hide Login button

                    Linkbutton3.Visible = true;   // Show Logout button
                    Linkbutton4.Visible = true;   // Show Hello User button
                    Linkbutton4.Text = "Hello, " + Session["Customer_Name"].ToString();  // Display customer name
                    Linkbutton5.Visible = true;   // Show Cart button
                    Linkbutton6.Visible = true; //Show Products button
                    Linkbutton7.Visible = true; //Show Profile button


                }
                else if (Session["role"].ToString() == "Manager" || Session["role"].ToString() == "Supervisor")
                {

                    Linkbutton1.Visible = false;  // Hide Sign Up button
                    Linkbutton2.Visible = false;  // Hide Login button

                    Linkbutton3.Visible = true;   // Show Logout button
                    Linkbutton4.Visible = true;   // Show Hello User button
                    Linkbutton4.Text = "Hello, " + Session["Employee_Name"].ToString();
                    Linkbutton5.Visible = false;   // Show Cart button
                    Linkbutton6.Visible = false; //Show Products button
                    Linkbutton7.Visible = false; //Show Profile button

                    DashBoard.Visible = true;
                }
                else if (Session["role"].ToString() == "Cashier")
                {
                    Linkbutton1.Visible = false;  // Hide Sign Up button
                    Linkbutton2.Visible = false;  // Hide Login button

                    Linkbutton3.Visible = true;   // Show Logout button
                    Linkbutton4.Visible = true;   // Show Hello User button
                    Linkbutton4.Text = "Hello, " + Session["Employee_Name"].ToString();
                    Linkbutton5.Visible = false;   // Show Cart button
                    Linkbutton6.Visible = false; //Show Products button
                    Linkbutton7.Visible = false; //Show Profile button

                    DashBoard.Visible = false;





                }
            }

            catch (Exception ex)
            {

            }
        }

        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("Signup.aspx");
        }

        protected void Linkbutton3_Click(object sender, EventArgs e)
        {
            // Store the role temporarily before clearing the session
            string userRole = Session["role"]?.ToString();

            // Clear session variables and abandon session
            Session.Clear();
            Session.Abandon();

            // Update visibility of UI elements
            Linkbutton4.Visible = false;   // Hide Hello User button
            Linkbutton2.Visible = true;    // Show Login button
            Linkbutton3.Visible = false;   // Hide Logout button
            DashBoard.Visible = false;
            Linkbutton5.Visible = false;   // Hide Cart button
            Linkbutton6.Visible = false;   // Hide Products button
            Linkbutton7.Visible = false;

            // Redirect based on user role
            if (userRole == "user")
            {
                Response.Redirect("Login.aspx");
            }
            else
            {
                Response.Redirect("Staff Login.aspx");
            }
        }


        protected void LinkButton6_Click(object sender, EventArgs e)
        {
            Response.Redirect("Staff Login.aspx");
        }

        protected void Linkbutton5_Click(object sender, EventArgs e)
        {
            Response.Redirect("Cart.aspx");
        }

        protected void Linkbutton6_Click(object sender, EventArgs e)
        {
            Response.Redirect("Products.aspx");
        }

        protected void Linkbutton7_Click(object sender, EventArgs e)
        {
            Response.Redirect("Profile.aspx");
        }

        protected void DashBoard_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}