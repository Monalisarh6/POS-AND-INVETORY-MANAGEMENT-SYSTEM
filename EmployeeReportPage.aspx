<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="EmployeeReportPage.aspx.cs" Inherits="Practice_1.EmployeeReportPage" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="padding-top:300px;">


        <a href="EmployeeReportPage.aspx">EmployeeReportPage.aspx</a></div>

    <div style="padding:20px;">

        <asp:Label ID="Label1" runat="server" Text="Enter Employee ID: "></asp:Label><asp:TextBox ID="IDTextBox" runat="server" TextMode="Number"></asp:TextBox>
    </div>

    <div style="padding:20px;">
        <asp:Label ID="Label2" runat="server" Text="Select Month: "></asp:Label><asp:DropDownList ID="DropDownList1" runat="server">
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

        <asp:Label ID="Label3" runat="server" Text="Enter Year: "></asp:Label><asp:TextBox ID="YearTextBox" runat="server" TextMode="Number"></asp:TextBox>
    </div>

    <div style="padding:20px;">


        <asp:Button ID="Button1" runat="server" Text="Print" OnClick="Button1_Click" />
        <asp:Button ID="Button2" runat="server" Text="Refresh" OnClick="Button2_Click" />


    </div>

    <div style="padding:20px;">

        <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" EnableDatabaseLogonPrompt="False" ReportSourceID="CrystalReportSource1" />
        <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
            <Report FileName="Reports\EmployeeReport.rpt">
            </Report>
        </CR:CrystalReportSource>
    </div>


    <div style="padding:20px;">


    </div>


</asp:Content>
