using System;
using System.Web.UI.WebControls;

namespace Practice_1
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Ensure GridView2 is hidden on initial page load
                GridView2.Visible = false;
                txtSearch.Visible = false;
                btnSearch.Visible = false;
                btnRefresh.Visible = false;

            }

            // Check if session is not null to avoid NullReferenceException
            if (Session["Customer_Email"] != null)
            {
                Label1.Text = Session["Customer_Email"].ToString();
            }
        }

        protected void btnViewSales_Click(object sender, EventArgs e)
        {
            // Display GridView2 when button is clicked
            GridView2.Visible = true;
            GridView2.DataBind(); // Refresh GridView2 data to ensure it's filtered
            txtSearch.Visible = true;
            btnSearch.Visible = true;
            btnRefresh.Visible = true;

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            // Ensure that the search textbox is not null or empty
            if (string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                // Display a message if the search box is empty
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please enter a Sale ID to search.');", true);
                return;
            }

            // Parse the Sale ID entered by the user
            int saleID;
            if (!int.TryParse(txtSearch.Text, out saleID))
            {
                // Show an error if the Sale ID is not a valid integer
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please enter a valid Sale ID.');", true);
                return;
            }

            // Check if Sale ID exists in GridView2
            bool saleIDExists = false;
            foreach (GridViewRow row in GridView2.Rows)
            {
                int gridSaleID = Convert.ToInt32(row.Cells[1].Text); // Assuming Sale_ID is in the second column
                if (gridSaleID == saleID)
                {
                    saleIDExists = true;
                    break;
                }
            }

            if (!saleIDExists)
            {
                // Display a message if the Sale ID does not exist
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Sale ID does not exist.');", true);
                return;
            }

            // If Sale ID exists, bind it to GridView1
            SqlDataSource3.SelectParameters["Sale_ID"].DefaultValue = saleID.ToString();
            GridView1.DataBind();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            // Clear GridView1 to allow for a new search
            SqlDataSource3.SelectParameters["Sale_ID"].DefaultValue = "-1"; // Set a non-existent ID
            GridView1.DataBind();
            // txtSearch.Text = string.Empty;
        }

        protected void btnEditDetails_Click(object sender, EventArgs e)
        {
            // Switch DetailsView to edit mode

            foreach (DataControlField field in DetailsView1.Fields)
            {
                // Check if the field is of type CommandField
                if (field is CommandField commandField)
                {
                    // Set the ShowEditButton to true by making the CommandField visible
                    commandField.Visible = true;
                }
            }
            DetailsView1.ChangeMode(DetailsViewMode.Edit);

        }



        protected void DetailsView1_ItemUpdating(object sender, DetailsViewUpdateEventArgs e)
        {

        }

        protected void DetailsView1_ItemUpdated(object sender, DetailsViewUpdatedEventArgs e)
        {

            foreach (DataControlField field in DetailsView1.Fields)
            {
                // Check if the field is of type CommandField
                if (field is CommandField commandField)
                {

                    // Set the ShowEditButton to true by making the CommandField visible
                    commandField.Visible = false;
                }
            }
            DetailsView1.ChangeMode(DetailsViewMode.ReadOnly);
        }

        protected void DetailsView1_ModeChanged(object sender, EventArgs e)
        {
            foreach (DataControlField field in DetailsView1.Fields)
            {
                // Check if the field is of type CommandField
                if (field is CommandField commandField)
                {
                    // Set the ShowEditButton to true by making the CommandField visible
                    commandField.Visible = false;
                }
            }
        }
    }
}