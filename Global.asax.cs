using System;
using System.Collections.Generic;

namespace Practice_1
{
    public class Global : System.Web.HttpApplication
    {

        protected void Application_Start(object sender, EventArgs e)
        {

        }

        protected void Session_Start(object sender, EventArgs e)
        {
            // Initialize the cartItems list
            List<CartItem> cartItems = new List<CartItem>();

            // Store it in the session
            Session["CartItems"] = cartItems;


            Session.Add("SaleTotal", 0);
            DateTime currentDate = DateTime.Now;
            string formattedDate = currentDate.ToString("yyyy-MM-dd");
            Session.Add("currentDate", formattedDate);
            Session.Add("EmployeeID", 1);



            Session.Add("Payment_Type", "");
            Session.Add("Collection_Method", "");
            Session.Add("Sale_Type", "Online");
            Session.Add("Archive_Status", "No");
            Session.Add("CartItemSaleID", 0);
            Session.Add("CartItemProductID", 0);
            Session.Add("CartItemQuantity", 0);
            Session.Add("CartItemTotalCost", 0.0m);








        }

        protected void Application_BeginRequest(object sender, EventArgs e)
        {

        }

        protected void Application_AuthenticateRequest(object sender, EventArgs e)
        {

        }

        protected void Application_Error(object sender, EventArgs e)
        {

        }

        protected void Session_End(object sender, EventArgs e)
        {
            Session["CartItems"] = null;


        }

        protected void Application_End(object sender, EventArgs e)
        {

        }
    }
}