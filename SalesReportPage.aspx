<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="SalesReportPage.aspx.cs" Inherits="Practice_1.SalesReportPage" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
                <link rel="stylesheet" type="text/css" href="~/CSS/SalesReportPage.css" />



<script type="text/javascript">
    function isNumberKey(evt) {
        var charCode = (evt.which) ? evt.which : evt.keyCode;
        // Only allow numbers (charCode 48-57), and optionally, a period (46) for decimals
        if (charCode > 31 && (charCode < 48 || charCode > 57))
            return false;
        return true;
    }
</script>

    <a href="SalesReportPage.aspx">SalesReportPage.aspx</a>


</asp:Content>






<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    
    
   
   <div id="PrintButtonDIV" style="padding-top:200px" ><asp:Button ID="Button1" runat="server" Text="Print" OnClick="Button1_Click" Width="81px"  Height="44px"/></div> 
    <div> <asp:Button ID="Button2" runat="server" Text="Refresh" OnClick="Button2_Click" /></div>
    
    
    <div id="CrystalReportViewerDIV" style=" " >

        

        <div id="DIVDropDownList">    <asp:DropDownList ID="DdlMonths" runat="server"  >
            <asp:ListItem Value="">Select Month</asp:ListItem>
            <asp:ListItem Value="January"></asp:ListItem>
            <asp:ListItem Value="February"></asp:ListItem>
            <asp:ListItem Value="March"></asp:ListItem>
            <asp:ListItem Value="April"></asp:ListItem>
            <asp:ListItem Value="May"></asp:ListItem>
            <asp:ListItem Value="June"></asp:ListItem>
            <asp:ListItem Value="July"></asp:ListItem>
            <asp:ListItem Value="August"></asp:ListItem>
            <asp:ListItem Value="September"></asp:ListItem>
            <asp:ListItem Value="October"></asp:ListItem>
            <asp:ListItem Value="November"></asp:ListItem>
            <asp:ListItem Value="December"></asp:ListItem>
            </asp:DropDownList> </div>

        
        <div > <asp:TextBox ID="TextBox1" runat="server" TextMode="Number" placeholder="Enter Year"></asp:TextBox></div>
           





        

        <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" ReportSourceID="CrystalReportSource1" EnableDatabaseLogonPrompt="False" ToolPanelView="None" />
        <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
            
            <Report FileName="Reports\SalesReport.rpt">
            </Report>

           
        </CR:CrystalReportSource>

        </div>

        

    <div>

        

    </div>
    <asp:LinkButton ID="QuickOrderButton" runat="server" CssClass="feature-link" OnClick="QuickOrderButton_Click">
            Quick Ordering
        </asp:LinkButton>

</asp:Content>
