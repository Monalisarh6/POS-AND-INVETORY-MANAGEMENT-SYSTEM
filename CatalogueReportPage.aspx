<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="CatalogueReportPage.aspx.cs" Inherits="Practice_1.CatalogueReportPage" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="padding-top:200px;">


    </div>


    <div style="padding:20px;">
        <asp:Button ID="PrintButton" runat="server" Text="Print" OnClick="PrintButton_Click" Height="102px" Width="315px" />

    </div>


    <div style="padding:20px;">
        <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" ReportSourceID="CrystalReportSource1" DisplayToolbar="False" ToolPanelView="None" />
        <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
            <Report FileName="Reports\CatalogueReport.rpt">
            </Report>
        </CR:CrystalReportSource>

    </div>




    <div style="padding:20px;">


    </div>




</asp:Content>
