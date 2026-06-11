using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using System;
using System.IO;

namespace Practice_1
{
    public partial class CatalogueBelowThresholdPage : System.Web.UI.Page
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

            // Load your Crystal Report
            reportDocument.Load(Server.MapPath("~/Reports/CatalogueBelowThresholdReport.rpt"));

            foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
            {
                TableLogOnInfo logOnInfo = table.LogOnInfo;
                logOnInfo.ConnectionInfo = connectionInfo;
                table.ApplyLogOnInfo(logOnInfo);

                CrystalReportViewer1.LogOnInfo.Add(logOnInfo);





            }
        }

        protected void PrintButton_Click(object sender, EventArgs e)
        {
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
    }
}