using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using System;
using System.IO;

namespace Practice_1
{
    public partial class DetailedSalesReportPage : System.Web.UI.Page
    {

        DateTime currentDate = DateTime.Now;

        ReportDocument reportDocument = new ReportDocument();

        protected void Page_Load(object sender, EventArgs e)
        {

            ConnectionInfo connectionInfo = new ConnectionInfo();
            connectionInfo.ServerName = "146.230.177.46";
            connectionInfo.DatabaseName = "G17Wst2024";
            connectionInfo.UserID = "G17Wst2024";
            connectionInfo.Password = "5266w";

            // Load your Crystal Report
            reportDocument.Load(Server.MapPath("~/Reports/DetailedSalesReport.rpt"));

            foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
            {
                TableLogOnInfo logOnInfo = table.LogOnInfo;
                logOnInfo.ConnectionInfo = connectionInfo;
                table.ApplyLogOnInfo(logOnInfo);

                CrystalReportViewer1.LogOnInfo.Add(logOnInfo);


            }

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (TextBox1.Text != "")//Year is specified
            {
                reportDocument.SetParameterValue("Month", DdlMonths.SelectedItem.Text);
                reportDocument.SetParameterValue("Year", TextBox1.Text);


                // Load your Crystal Report
                //ReportDocument reportDocument = new ReportDocument();
                reportDocument.Load(Server.MapPath("~/Reports/DetailedSalesReport.rpt"));




                // Set the database credentials
                //reportDocument.SetDatabaseLogon("G17Wst2024", "5266w", "146.230.177.46", "G17Wst2024");

                /*

                 foreach (System.Web.UI.WebControls.Table table in reportDocument.Database.Tables)
                {
                    TableLogOnInfo logOnInfo = table.LogOnInfo;
                    logOnInfo.ConnectionInfo.UserID = "G17Wst2024";
                    logOnInfo.ConnectionInfo.Password = "5266w";
                    logOnInfo.ConnectionInfo.ServerName = "146.230.177.46";
                    logOnInfo.ConnectionInfo.DatabaseName = "G17Wst2024";
                    table.ApplyLogOnInfo(logOnInfo);
                }








                 */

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
            else//Year is not specified
            {

                reportDocument.SetParameterValue("Month", DdlMonths.SelectedItem.Text);
                reportDocument.SetParameterValue("Year", currentDate.Year);


                // Load your Crystal Report
                //ReportDocument reportDocument = new ReportDocument();
                reportDocument.Load(Server.MapPath("~/Reports/DetailedSalesReport.rpt"));




                // Set the database credentials
                //reportDocument.SetDatabaseLogon("G17Wst2024", "5266w", "146.230.177.46", "G17Wst2024");

                /*

                 foreach (System.Web.UI.WebControls.Table table in reportDocument.Database.Tables)
                {
                    TableLogOnInfo logOnInfo = table.LogOnInfo;
                    logOnInfo.ConnectionInfo.UserID = "G17Wst2024";
                    logOnInfo.ConnectionInfo.Password = "5266w";
                    logOnInfo.ConnectionInfo.ServerName = "146.230.177.46";
                    logOnInfo.ConnectionInfo.DatabaseName = "G17Wst2024";
                    table.ApplyLogOnInfo(logOnInfo);
                }








                 */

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
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            if (TextBox1.Text != "") //Year specified
            {

                ConnectionInfo connectionInfo = new ConnectionInfo();
                connectionInfo.ServerName = "146.230.177.46";
                connectionInfo.DatabaseName = "G17Wst2024";
                connectionInfo.UserID = "G17Wst2024";
                connectionInfo.Password = "5266w";

                ReportDocument reportDocument = new ReportDocument();
                reportDocument.Load(Server.MapPath("~/Reports/DetailedSalesReport.rpt"));

                reportDocument.SetParameterValue("Month", DdlMonths.SelectedItem.Text);
                reportDocument.SetParameterValue("Year", TextBox1.Text);


                foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
                {
                    TableLogOnInfo logOnInfo = table.LogOnInfo;
                    logOnInfo.ConnectionInfo = connectionInfo;
                    table.ApplyLogOnInfo(logOnInfo);
                }



                CrystalReportViewer1.ReportSource = reportDocument;
                // CrystalReportViewer1.DataBind();
                //CrystalReportViewer1.RefreshReport();



            }
            else //Year is not specified
            {

                ConnectionInfo connectionInfo = new ConnectionInfo();
                connectionInfo.ServerName = "146.230.177.46";
                connectionInfo.DatabaseName = "G17Wst2024";
                connectionInfo.UserID = "G17Wst2024";
                connectionInfo.Password = "5266w";

                ReportDocument reportDocument = new ReportDocument();
                reportDocument.Load(Server.MapPath("~/Reports/DetailedSalesReport.rpt"));

                reportDocument.SetParameterValue("Month", DdlMonths.SelectedItem.Text);
                reportDocument.SetParameterValue("Year", currentDate.Year);


                foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
                {
                    TableLogOnInfo logOnInfo = table.LogOnInfo;
                    logOnInfo.ConnectionInfo = connectionInfo;
                    table.ApplyLogOnInfo(logOnInfo);
                }



                CrystalReportViewer1.ReportSource = reportDocument;
                // CrystalReportViewer1.DataBind();
                //CrystalReportViewer1.RefreshReport();




            }
        }
    }
}