<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="CatalogueBelowThresholdPage.aspx.cs" Inherits="Practice_1.CatalogueBelowThresholdPage" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">






    <div style="padding:200px;">
        


    </div>

    <div style="padding:20px;">

        <asp:Button ID="PrintButton" runat="server" Text="Print" OnClick="PrintButton_Click" Height="76px" Width="190px" />
    </div>

    <div style="padding:20px;">
        <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" ReportSourceID="CrystalReportSource1" DisplayToolbar="False" ToolPanelView="None" />
        <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
            <report filename="Reports\CatalogueBelowThresholdReport.rpt">
            </report>
        </CR:CrystalReportSource>

    </div>





</asp:Content>
