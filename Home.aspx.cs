using System;

namespace Practice_1
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void QuickOrderButton_Click(object sender, EventArgs e)
        {
            Response.Redirect("Products.aspx");
        }
    }
}