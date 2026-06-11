using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI.WebControls;

namespace Practice_1
{
    public partial class Cart : System.Web.UI.Page
    {



        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCartGrid();
            }

            //ddlPaymentMethod.SelectedValue = "Card";
            //ddlPaymentMethod.Enabled = false;


        }

        private void BindCartGrid()
        {
            if (Session["CartTable"] != null)
            {
                gvCart.DataSource = (DataTable)Session["CartTable"];
                gvCart.DataBind();
                CalculateTotalPrice();
            }
            else
            {
                gvCart.DataSource = null;
                gvCart.DataBind();
                lblTotal.Text = "Total: R0.00"; // Reset total display
            }
        }

        private void CalculateTotalPrice()
        {
            decimal total = 0;
            DataTable dt = (DataTable)Session["CartTable"];
            if (dt != null)
            {
                foreach (DataRow row in dt.Rows)
                {
                    total += Convert.ToDecimal(row["TotalPrice"]);
                }
            }
            lblTotal.Text = $"Total: {total:C}"; // Update total display
            Session["SaleTotal"] = total;
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {

            List<CartItem> cartItems = Session["CartItems"] as List<CartItem>;

            // Check if the cart is empty
            if (Session["CartTable"] == null || ((DataTable)Session["CartTable"]).Rows.Count == 0)
            {
                lblConfirmationMessage.Text = "Your cart is empty. Please add items before checking out.";
                lblConfirmationMessage.Visible = true;
                return;
            }

            string paymentMethod = ddlPaymentMethod.SelectedValue;

            if (string.IsNullOrEmpty(paymentMethod))
            {
                //lblConfirmationMessage.Text = "Please select a payment method.";
                //lblConfirmationMessage.Visible = true;

                // Display JavaScript alert
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please select a Payment Method.');", true);
                return;
            }

            DateTime currentTime = DateTime.Now;
            string formattedTime = currentTime.ToString("HH:mm:ss");
            Session.Add("currentTime", formattedTime);



            if (string.IsNullOrEmpty(DropDownList1.SelectedValue))
            {
                // Display JavaScript alert
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please select a Collection Method.');", true);
                return;
            }

            else
            {

                SqlDataSource1.Insert();

            }


            foreach (CartItem cartitem in cartItems)
            {
                Session["CartItemSaleID"] = cartitem.SaleID;
                Session["CartItemProductID"] = cartitem.ProductID;
                Session["CartItemQuantity"] = cartitem.ItemQuantity;
                Session["CartItemTotalCost"] = cartitem.TotalCost;

                SqlDataSource2.Insert();
                SqlDataSource3.Update();

            }

            cartItems.Clear();
            //Session["CartItems"] = null;



            // Check if CurrentSaleID exists in the session and is an integer
            if (Session["CurrentSaleID"] != null && int.TryParse(Session["CurrentSaleID"].ToString(), out int currentSaleID))
            {
                // Increment the value by 1
                currentSaleID += 1;

                // Update the session variable with the new value
                Session["CurrentSaleID"] = currentSaleID;
            }
            else
            {
                // Initialize CurrentSaleID if it does not exist
                Session["CurrentSaleID"] = 1;
            }


            // Simulate payment processing
            lblConfirmationMessage.Text = "Thank you for your payment! We will be at your doorstep in no time.";
            lblConfirmationMessage.Visible = true;



            // Clear the cart after checkout
            Session["CartTable"] = null; // Clear the cart
            CalculateTotalPrice(); // Reset the total
            BindCartGrid(); // Update cart display after checkout



            // Get the sale number from the session
            string saleNumber = Session["CartItemSaleID"]?.ToString();

            // Build the JavaScript with the dynamic sale number
            string script = $"if (confirm('Would you like to print the receipt for Sale Number: {saleNumber}?')) " +
                            "{ window.location = 'ReceiptPage.aspx'; }";

            // Register the script to run on the client side
            ClientScript.RegisterStartupScript(this.GetType(), "confirmRedirect", script, true);
        }

        protected void gvCart_RowCommand(object sender, GridViewCommandEventArgs e)
        {

            List<CartItem> cartItems = Session["CartItems"] as List<CartItem>;
            if (e.CommandName == "Remove")
            {
                // Get the product ID from the command argument
                string productId = e.CommandArgument.ToString();
                RemoveItemFromCart(productId);
                cartItems.RemoveAll(item => item.ProductID == Convert.ToInt32(productId));
                Session["cartItems"] = cartItems;
            }
        }

        private void RemoveItemFromCart(string productId)
        {
            DataTable dt = (DataTable)Session["CartTable"];
            if (dt != null)
            {
                DataRow[] rowsToRemove = dt.Select($"ProductID = '{productId}'");
                foreach (DataRow row in rowsToRemove)
                {
                    dt.Rows.Remove(row);
                }

                Session["CartTable"] = dt; // Update the session
                BindCartGrid(); // Rebind the grid
            }
        }
    }
}
