<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Practice_1.Cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cart-section {
            margin: 20px 0;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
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
                
                <div class="cart-section">
                    <h3>Shopping Cart</h3>
                    <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="False"
                        CssClass="table table-bordered" EmptyDataText="Your cart is empty" OnRowCommand="gvCart_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="ProductID" HeaderText="ID" />
                            <asp:BoundField DataField="ProductName" HeaderText="Product" />
                            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                            <asp:BoundField DataField="UnitPrice" HeaderText="Unit Price" DataFormatString="{0:C}" />
                            <asp:BoundField DataField="TotalPrice" HeaderText="Total" DataFormatString="{0:C}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnRemove" runat="server" Text="Remove" CommandName="Remove" CommandArgument='<%# Eval("ProductID") %>' CssClass="btn btn-danger" OnClientClick="return confirm('Are you sure you want to remove this item from your cart?');" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>

                    <div class="cart-summary">
                        <asp:Label ID="lblTotal" runat="server" CssClass="total-amount" Text="Total: R0.00"></asp:Label>
                    </div>

                    
                    <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-select">
                        <asp:ListItem Value="">Select Payment Method</asp:ListItem>
                        <asp:ListItem Value="Cash">Cash</asp:ListItem>
                        <asp:ListItem Value="Card">Card</asp:ListItem>
                    </asp:DropDownList>

                    <asp:DropDownList ID="DropDownList1" runat="server">
                        <asp:ListItem Value="">Select Collection Method</asp:ListItem>
                        <asp:ListItem>Delivery</asp:ListItem>
                        <asp:ListItem Value="Collection"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:Button ID="btnCheckout" runat="server" Text="Checkout" OnClick="btnCheckout_Click" CssClass="btn btn-success mt-2"  />
                    <asp:Label ID="lblConfirmationMessage" runat="server" CssClass="alert alert-info" Visible="false"></asp:Label>
                </div>
                <div style="padding:20px;">

                    

                </div>
            </div>
        </div>
    </div>

    <div style="padding:20px;">

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" InsertCommand="INSERT INTO SALE(Sale_ID, Customer_ID, Employee_ID, Sale_Total, Sale_Date, Payment_Type, Sale_Time, Collection_Method, Sale_Type, Archive_Status) VALUES (@SaleID, @CustomerID, @EmployeeID, @SaleTotal, @SaleDate, @PaymentType, @SaleTime, @CollectionMethod, @SaleType,&nbsp;@ArchiveStatus)" SelectCommand="SELECT * FROM [CUSTOMER]">
            <InsertParameters>
                <asp:SessionParameter Name="SaleID" SessionField="CurrentSaleID" />
                <asp:SessionParameter Name="CustomerID" SessionField="CustomerID" />
                <asp:SessionParameter Name="EmployeeID" SessionField="EmployeeID" />
                <asp:SessionParameter Name="SaleTotal" SessionField="SaleTotal" />
                <asp:SessionParameter Name="SaleDate" SessionField="currentDate" />
                <asp:ControlParameter ControlID="ddlPaymentMethod" Name="PaymentType" PropertyName="SelectedValue" />
                <asp:SessionParameter Name="SaleTime" SessionField="currentTime" />
                <asp:ControlParameter ControlID="DropDownList1" Name="CollectionMethod" PropertyName="SelectedValue" />
                <asp:SessionParameter DefaultValue="Online" Name="SaleType" SessionField="Sale_Type" />
                <asp:SessionParameter DefaultValue="No" Name="ArchiveStatus" SessionField="Archive_Status" />
            </InsertParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" InsertCommand="INSERT INTO SALE_ITEMS(Sale_ID, Product_ID, item_Quantity, total_Cost, item_VAT, Archive_Status) VALUES (@SaleID, @ProductID, @ItemQuantity, @TotalCost, @ItemVAT, @ArchiveStatus)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [SALE_ITEMS]">
            <InsertParameters>
                <asp:SessionParameter DefaultValue="" Name="SaleID" SessionField="CartItemSaleID" />
                <asp:SessionParameter DefaultValue="" Name="ProductID" SessionField="CartItemProductID" />
                <asp:SessionParameter DefaultValue="" Name="ItemQuantity" SessionField="CartItemQuantity" />
                <asp:SessionParameter DefaultValue="" Name="TotalCost" SessionField="CartItemTotalCost" />
                <asp:Parameter DefaultValue="Null" Name="ItemVAT" Type="DBNull" />
                <asp:Parameter DefaultValue="Null" Name="ArchiveStatus" Type="DBNull" />
            </InsertParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" SelectCommand="SELECT * FROM [PRODUCT]" UpdateCommand="UPDATE PRODUCT SET available_Stock = available_Stock - @ItemQuantity WHERE (Product_ID = @ProductID)">
            <UpdateParameters>
                <asp:SessionParameter Name="ItemQuantity" SessionField="CartItemQuantity" />
                <asp:SessionParameter Name="ProductID" SessionField="CartItemProductID" />
            </UpdateParameters>
        </asp:SqlDataSource>
       

    </div>



    <script type="text/javascript">
    function confirmRedirect() {
        var userConfirmed = confirm("Would you like to Print Receipt?");
        if (userConfirmed) {
            window.location.href = 'ReceiptPage.aspx'; // Redirect to your desired page
            return false; // Prevents form submission
        }
        return false; // Prevents form submission if "No" is clicked
    }
    </script>


</asp:Content>
