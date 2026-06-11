using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI.WebControls;

namespace Practice_1
{
    public partial class Products : System.Web.UI.Page
    {
        private const int DefaultAvailableStock = 10;



        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InitializeCart();
                BindProductGrid(); // Bind available stock for product selection
            }



        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {


            List<CartItem> cartItems = (List<CartItem>)Session["cartItems"];

            if (e.CommandName == "AddToCart")
            {
                // Get the selected product ID
                int productId = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = (GridViewRow)(((Button)e.CommandSource).NamingContainer);

                string productName = row.Cells[1].Text;
                decimal salePrice = Convert.ToDecimal(row.Cells[2].Text);

                DropDownList ddlQuantity = (DropDownList)row.FindControl("DropDownList1");
                int requestedQuantity = Convert.ToInt32(ddlQuantity.SelectedValue);

                if (requestedQuantity <= 0)
                {
                    ShowError("Please select a quantity greater than 0");
                    return;
                }

                int availableStock = DefaultAvailableStock; // Can be set dynamically per product
                if (requestedQuantity > availableStock)
                {
                    ShowError("Requested quantity exceeds available stock");
                    return;
                }

                AddOrUpdateCartItem(productId, productName, requestedQuantity, salePrice);



                ddlQuantity.SelectedIndex = 0;
                cartItems.Add(new CartItem(Convert.ToInt32(Session["CurrentSaleID"].ToString()), productId, requestedQuantity, requestedQuantity * salePrice));


            }
            else if (e.CommandName == "RemoveFromCart")
            {
                int productId = Convert.ToInt32(e.CommandArgument);
                RemoveCartItem(productId);
                cartItems.RemoveAll(item => item.ProductID == productId);

            }

            Session["CartItems"] = cartItems;

        }

        private void InitializeCart()
        {
            if (Session["CartTable"] == null)
            {
                DataTable dt = new DataTable();
                dt.Columns.Add("ProductID", typeof(int));
                dt.Columns.Add("ProductName", typeof(string));
                dt.Columns.Add("Quantity", typeof(int));
                dt.Columns.Add("UnitPrice", typeof(decimal));
                dt.Columns.Add("TotalPrice", typeof(decimal));
                Session["CartTable"] = dt;
            }
        }

        private void AddOrUpdateCartItem(int productId, string productName, int quantity, decimal unitPrice)
        {
            DataTable dt = (DataTable)Session["CartTable"];
            DataRow[] rows = dt.Select($"ProductID = {productId}");

            if (rows.Length > 0)
            {
                // Update existing item
                int newQuantity = Convert.ToInt32(rows[0]["Quantity"]) + quantity;
                rows[0]["Quantity"] = newQuantity;
                rows[0]["TotalPrice"] = newQuantity * unitPrice;
            }
            else
            {
                // Add new item
                DataRow dr = dt.NewRow();
                dr["ProductID"] = productId;
                dr["ProductName"] = productName;
                dr["Quantity"] = quantity;
                dr["UnitPrice"] = unitPrice;
                dr["TotalPrice"] = quantity * unitPrice;
                dt.Rows.Add(dr);
            }

            Session["CartTable"] = dt;
            CalculateTotalPrice();
        }

        private void RemoveCartItem(int productId)
        {
            DataTable dt = (DataTable)Session["CartTable"];
            DataRow[] rows = dt.Select($"ProductID = {productId}");

            if (rows.Length > 0)
            {
                dt.Rows.Remove(rows[0]);
            }

            Session["CartTable"] = dt;
            CalculateTotalPrice();
        }

        private void CalculateTotalPrice()
        {
            decimal total = 0;
            DataTable dt = (DataTable)Session["CartTable"];
            foreach (DataRow row in dt.Rows)
            {
                total += Convert.ToDecimal(row["TotalPrice"]);
            }
            Session["TotalPrice"] = total;
        }

        private void ShowError(string message)
        {
            // Assuming you have a label on the page to display errors
            //lblError.Text = message;
            //lblError.Visible = true;
        }

        private void BindProductGrid()
        {
            // Bind available stock for selection in the product GridView.
            foreach (GridViewRow row in GridView1.Rows)
            {
                DropDownList ddlQuantity = (DropDownList)row.FindControl("DropDownList1");
                for (int i = 1; i <= DefaultAvailableStock; i++) // Example stock
                {
                    ddlQuantity.Items.Add(new ListItem(i.ToString(), i.ToString()));
                }
            }
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}
