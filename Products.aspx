<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Practice_1.Products" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cart-section {
            margin: 20px 0;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .cart-summary {
            margin-top: 15px;
            text-align: right;
            padding: 10px;
        }
        .total-amount {
            font-size: 1.2em;
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <!-- Products GridView -->
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    DataKeyNames="Product_ID" DataSourceID="SqlDataSource1" 
                    OnRowCommand="GridView1_RowCommand"
                    CssClass="table table-striped" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:BoundField DataField="Product_ID" HeaderText="Product ID" InsertVisible="False" ReadOnly="True" SortExpression="Product_ID" />
                        <asp:BoundField DataField="name" HeaderText="Product Name" SortExpression="name" />
                        <asp:BoundField DataField="Sale_Price" HeaderText="Product Price" SortExpression="Sale_Price" />
                        <asp:ImageField HeaderText="Product Image" DataImageUrlField="Product_ID" DataImageUrlFormatString="~/img/Products/{0}.jpeg">
                            <ItemStyle Width="150px" Height="150px" HorizontalAlign="Center" VerticalAlign="Middle" />
                            <ControlStyle CssClass="img-responsive" Height="150px" Width="150px" />
                        </asp:ImageField>
                        <asp:TemplateField HeaderText="Quantity">
                            <ItemTemplate>
                                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select">
                                    <asp:ListItem>0</asp:ListItem>
                                    
                                </asp:DropDownList>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" 
                                    CommandName="AddToCart" CommandArgument='<%# Eval("Product_ID") %>'
                                    CssClass="btn btn-primary btn-sm" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" 
                    SelectCommand="SELECT [Product_ID], [name], [Sale_Price] FROM [PRODUCT]">
                </asp:SqlDataSource>
                
                

                
            </div>
        </div>
    </div>

    <div style="padding:20px;">

        <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
        <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>

        <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
        <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
        <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
        <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True">
            <asp:ListItem>Collection</asp:ListItem>
            <asp:ListItem Value="Delivery"></asp:ListItem>
        </asp:DropDownList>
        <asp:Label ID="Label7" runat="server" Text="Label"></asp:Label>
        <asp:Label ID="Label6" runat="server" Text="Label"></asp:Label>
        <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label>

    </div>
</asp:Content>
