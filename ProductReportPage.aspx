<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="ProductReportPage.aspx.cs" Inherits="Practice_1.ProductReportPage" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="padding-top:200px;">


    </div>
    <div style="padding:20px;">



    </div>
    <div style="padding:20px;">


    </div>
    <div style="padding:20px;">

        <asp:Label ID="Label1" runat="server" Text="Select Product"></asp:Label><asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1" DataTextField="name" DataValueField="name"></asp:DropDownList>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" SelectCommand="SELECT [name] FROM [PRODUCT]"></asp:SqlDataSource>
        <asp:Label ID="Label2" runat="server" Text="Select Month"></asp:Label><asp:DropDownList ID="DdlMonths" runat="server">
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

        
    </div>
    <div style="padding:20px;">
        <asp:Label ID="Label3" runat="server" Text="Enter Year"></asp:Label><asp:TextBox ID="TextBox1" runat="server" TextMode="Number"></asp:TextBox>

    </div>

    <div style="padding:20px;">

        <asp:Button ID="PrintButton" runat="server" Text="Print" OnClick="PrintButton_Click" /><asp:Button ID="RefreshButton" runat="server" Text="Refresh" OnClick="RefreshButton_Click" />
    </div>


    <div style="padding:20px;">

        <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" ReportSourceID="CrystalReportSource1" EnableDatabaseLogonPrompt="False" DisplayToolbar="False" ToolPanelView="None" />
        <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
            <Report FileName="Reports\ProductReport.rpt">
            </Report>
        </CR:CrystalReportSource>
    </div>

</asp:Content>
