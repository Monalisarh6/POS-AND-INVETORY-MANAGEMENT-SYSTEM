<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ReceiptPage.aspx.cs" Inherits="Practice_1.ReceiptPage" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div style="padding:20px;">
            <asp:Button ID="btnPrint" runat="server" Text="Print Receipt" 
    OnClientClick="return confirm('Are you sure you want to print the receipt?');" 
    OnClick="btnPrint_Click" />

            <asp:Button ID="Button1" runat="server" Text="Refresh" OnClick="Button1_Click" /><asp:TextBox ID="TextBox1" runat="server" TextMode="Number" placeholder="Enter SaleID" ></asp:TextBox>
        </div>
        <div style="padding:20px;">
            <asp:Button ID="Button2" runat="server" Text="Return Home" OnClick="Button2_Click" />
        
            <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" EnableDatabaseLogonPrompt="False" ReportSourceID="CrystalReportSource1" DisplayToolbar="False" ToolPanelView="None" />
            <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
                <Report FileName="Reciept.rpt">
                   
                </Report>
            </CR:CrystalReportSource>
        </div>
        <div style="padding:20px;">



        </div>
        <div style="padding:20px;">


        </div>
        <div style="padding:20px;">


        </div>
        <div style="padding:20px;">


        </div>
        <div style="padding:20px;">


        </div>
    </form>
</body>
</html>
