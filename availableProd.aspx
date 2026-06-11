<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="availableProd.aspx.cs" Inherits="Practice_1.availableProd" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .welcome-message 
        {
            text-align: center;
            margin-top: 20px;
            font-size: 18px;
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row">
            <div class="col-md-6 mx-auto">
                <div class="card">
                    <div class="card-body">
                        <div class="welcome-message">
                            <asp:Label ID="LabelWelcome" runat="server" Text=""></asp:Label>
                        </div>

                        <div class="row">
                            <div class="col">
                                <asp:Button ID="ButtonFetch" runat="server" Text="Fetch Products" OnClick="ButtonFetch_Click" CssClass="btn btn-primary btn-block" />
                            </div>
                        </div>

                        <asp:GridView ID="GridView1" runat="server" ></asp:GridView>
                    </div>
                </div>

                
                <div class="col-md-6" style="text-align: right;">
                    <a href="Home.aspx">Back to Home</a>
                </div>
            </div>
            <br>
        </div>
    </div>
</asp:Content>
