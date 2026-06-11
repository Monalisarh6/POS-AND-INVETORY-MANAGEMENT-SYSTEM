using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using System;
using System.IO;

namespace Practice_1
{
    public partial class CustomerReportPage : System.Web.UI.Page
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

            reportDocument.Load(Server.MapPath("~/Reports/CustomerReport.rpt"));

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
            if (CustomerIDTextBox.Text == "")
            {

                // Show alert if TextBox1 is empty
                string script = "alert('Please fill in the required field.');";
                ClientScript.RegisterStartupScript(this.GetType(), "Alert", script, true);


            }
            else
            {

                if (YearTextBox.Text != "")//Year is specified
                {

                    reportDocument.SetParameterValue("Month", DropDownList1.SelectedItem.Text);
                    reportDocument.SetParameterValue("Year", YearTextBox.Text);
                    reportDocument.SetParameterValue("CustomerID", CustomerIDTextBox.Text);

                    // Load your Crystal Report
                    //ReportDocument reportDocument = new ReportDocument();
                    reportDocument.Load(Server.MapPath("~/Reports/CustomerReport.rpt"));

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

                    reportDocument.SetParameterValue("Month", DropDownList1.SelectedItem.Text);
                    reportDocument.SetParameterValue("Year", currentDate.Year);
                    reportDocument.SetParameterValue("CustomerID", CustomerIDTextBox.Text);


                    // Load your Crystal Report
                    reportDocument.Load(Server.MapPath("~/Reports/CustomerReport.rpt"));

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
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            if (CustomerIDTextBox.Text == "")
            {

                // Show alert if TextBox1 is empty
                string script = "alert('Please fill in the required field.');";
                ClientScript.RegisterStartupScript(this.GetType(), "Alert", script, true);

            }
            else
            {

                if (YearTextBox.Text != "") //Year specified
                {

                    ConnectionInfo connectionInfo = new ConnectionInfo();
                    connectionInfo.ServerName = "146.230.177.46";
                    connectionInfo.DatabaseName = "G17Wst2024";
                    connectionInfo.UserID = "G17Wst2024";
                    connectionInfo.Password = "5266w";

                    ReportDocument reportDocument = new ReportDocument();
                    reportDocument.Load(Server.MapPath("~/Reports/CustomerReport.rpt"));

                    reportDocument.SetParameterValue("Month", DropDownList1.SelectedItem.Text);
                    reportDocument.SetParameterValue("Year", YearTextBox.Text);
                    reportDocument.SetParameterValue("CustomerID", CustomerIDTextBox.Text);



                    foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
                    {
                        TableLogOnInfo logOnInfo = table.LogOnInfo;
                        logOnInfo.ConnectionInfo = connectionInfo;
                        table.ApplyLogOnInfo(logOnInfo);
                    }



                    CrystalReportViewer1.ReportSource = reportDocument;
                }
                else //Year is not specified
                {

                    ConnectionInfo connectionInfo = new ConnectionInfo();
                    connectionInfo.ServerName = "146.230.177.46";
                    connectionInfo.DatabaseName = "G17Wst2024";
                    connectionInfo.UserID = "G17Wst2024";
                    connectionInfo.Password = "5266w";

                    ReportDocument reportDocument = new ReportDocument();
                    reportDocument.Load(Server.MapPath("~/Reports/CustomerReport.rpt"));

                    reportDocument.SetParameterValue("Month", DropDownList1.SelectedItem.Text);
                    reportDocument.SetParameterValue("Year", currentDate.Year);
                    reportDocument.SetParameterValue("CustomerID", CustomerIDTextBox.Text);



                    foreach (CrystalDecisions.CrystalReports.Engine.Table table in reportDocument.Database.Tables)
                    {
                        TableLogOnInfo logOnInfo = table.LogOnInfo;
                        logOnInfo.ConnectionInfo = connectionInfo;
                        table.ApplyLogOnInfo(logOnInfo);
                    }



                    CrystalReportViewer1.ReportSource = reportDocument;
                }



            }
        }
    }
}