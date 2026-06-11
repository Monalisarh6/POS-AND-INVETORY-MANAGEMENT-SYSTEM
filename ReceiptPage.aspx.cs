using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using System;
using System.IO;

namespace Practice_1
{
    public partial class ReceiptPage : System.Web.UI.Page
    {


        DateTime currentDate = DateTime.Now;

        ReportDocument reportDocument = new ReportDocument();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Set up database credentials
            ConnectionInfo connectionInfo = new ConnectionInfo();
            connectionInfo.ServerName = "146.230.177.46";
            connectionInfo.DatabaseName = "G17Wst2024";
            connectionInfo.UserID = "G17Wst2024";
            connectionInfo.Password = "5266w";



            reportDocument.Load(Server.MapPath("~/Reciept.rpt"));
            //reportDocument.SetParameterValue("SaleID", Convert.ToInt32(Session["CurrentSaleID"].ToString()) - 1);

            foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
            {
                TableLogOnInfo logOnInfo = table.LogOnInfo;
                logOnInfo.ConnectionInfo = connectionInfo;
                table.ApplyLogOnInfo(logOnInfo);

                CrystalReportViewer1.LogOnInfo.Add(logOnInfo);
            }
        }

        protected void btnPrint_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(TextBox1.Text))
            {
                reportDocument.SetParameterValue("SaleID", Convert.ToInt32(Session["CurrentSaleID"].ToString()) - 1);


            }
            else
            {
                reportDocument.SetParameterValue("SaleID", TextBox1.Text);



            }


            // Load your Crystal Report
            //ReportDocument reportDocument = new ReportDocument();
            reportDocument.Load(Server.MapPath("~/Reciept.rpt"));

            // Set up database credentials
            ConnectionInfo connectionInfo = new ConnectionInfo();
            connectionInfo.ServerName = "146.230.177.46";
            connectionInfo.DatabaseName = "G17Wst2024";
            connectionInfo.UserID = "G17Wst2024";
            connectionInfo.Password = "5266w";



            foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
            {
                TableLogOnInfo logOnInfo = table.LogOnInfo;
                logOnInfo.ConnectionInfo = connectionInfo;
                table.ApplyLogOnInfo(logOnInfo);
            }



            // Export the report to PDF format
            using (Stream exportStream = reportDocument.ExportToStream(ExportFormatType.PortableDocFormat))
            using (MemoryStream memoryStream = new MemoryStream())
            {
                // Copy the exportStream to memoryStream
                exportStream.CopyTo(memoryStream);

                // Send the PDF to the browser
                Response.Clear();
                Response.ContentType = "application/pdf";
                Response.AddHeader("content-disposition", "inline;filename=Report.pdf");
                Response.BinaryWrite(memoryStream.ToArray());
                Response.End();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {




            // Set up database credentials
            ConnectionInfo connectionInfo = new ConnectionInfo();
            connectionInfo.ServerName = "146.230.177.46";
            connectionInfo.DatabaseName = "G17Wst2024";
            connectionInfo.UserID = "G17Wst2024";
            connectionInfo.Password = "5266w";


            ReportDocument reportDocument = new ReportDocument();


            reportDocument.Load(Server.MapPath("~/Reciept.rpt"));
            if (string.IsNullOrEmpty(TextBox1.Text))
            {
                reportDocument.SetParameterValue("SaleID", Convert.ToInt32(Session["CurrentSaleID"].ToString()) - 1);


            }
            else
            {
                reportDocument.SetParameterValue("SaleID", TextBox1.Text);



            }

            foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
            {
                TableLogOnInfo logOnInfo = table.LogOnInfo;
                logOnInfo.ConnectionInfo = connectionInfo;
                table.ApplyLogOnInfo(logOnInfo);
            }


            CrystalReportViewer1.ReportSource = reportDocument;
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            // Register JavaScript to close the current tab and open a new page
            string script = "window.open('Home.aspx', '_self'); window.close();";
            ClientScript.RegisterStartupScript(this.GetType(), "Redirect", script, true);
        }

    }
}