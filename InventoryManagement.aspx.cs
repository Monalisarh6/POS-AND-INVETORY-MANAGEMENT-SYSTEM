using System;
using System.Web.UI.WebControls;

namespace Practice_1
{
    public partial class InventoryManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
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