<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Practice_1.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container">
        <div class="row">
            <div class="col-md-6 mx-auto">

                <div class="card">
                    <div class="card-body">

                        <div class="row">
                            <div class="col">
                                <center>
                                <img width="150px" src="img/Userlogin.png" />
                                </center>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <center>
                                <h3>Customer Login</h3>
                                </center>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <hr>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <label>Customer Email</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="Textbox1" runat="server" 
                                        placeholder="Enter email" ></asp:TextBox>
                                </div>

                                <label>Password</label>
                                <div class="form-group">
                                    <asp:TextBox CssClass="form-control" ID="Textbox2" runat="server" 
                                        placeholder="Password" TextMode="Password"></asp:TextBox>
                                </div>

                                <div class="form-group">
                                    <asp:Button CssClass="btn btn-success btn-block" ID="Button1" runat="server" Text="Enter" OnClick="Button1_Click" />

                                </div>
                                
                                <div class="form-group">
                                    <a href="Signup.aspx">
                                    <asp:Button CssClass="btn btn-primary btn-block" ID="Button2" runat="server" 
                                        Text="Sign Up" OnClick="Button2_Click" /></a>

                                </div>

                            </div>
                        </div>

                    </div>
                </div>

               <div class="row">
                    <div class="col-md-6">
                        <a href="Staff Login.aspx">Staff Login</a>
                    </div> 
                    <div class="col-md-6" style="text-align: right;">
                        <a href="Home.aspx">Back to Home</a>
                    </div>
                </div>
                <br>

            </div>
        </div>
    </div>

</asp:Content>
