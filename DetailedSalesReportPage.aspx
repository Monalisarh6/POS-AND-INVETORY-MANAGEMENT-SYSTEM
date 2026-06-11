<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="DetailedSalesReportPage.aspx.cs" Inherits="Practice_1.DetailedSalesReportPage" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="padding:20px;">


    </div>


   <div style ="padding-top:150px;"><asp:Button ID="Button1" runat="server" Text="Print" OnClick="Button1_Click" /></div> 
    <div> <asp:Button ID="Button2" runat="server" Text="Refrsh" OnClick="Button2_Click" /></div>

    <div >

        <asp:DropDownList ID="DdlMonths" runat="server">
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
        </asp:DropDownList>

        

    <div >
        <asp:Label ID="Label1" runat="server" Text="Enter Year"></asp:Label><asp:TextBox ID="TextBox1" runat="server" TextMode="Number"></asp:TextBox>

    </div>


    <div>
        <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" ReportSourceID="CrystalReportSource1" DisplayToolbar="False" ToolPanelView="None" />
    </div>
    <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
        <Report FileName="Reports\DetailedSalesReport.rpt">
        </Report>
    </CR:CrystalReportSource>


</asp:Content>
