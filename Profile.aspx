<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Practice_1.Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">   
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="display: flex; flex-direction: column; justify-content: center; align-items: center; width: 100%; padding: 20px;">
        <div style="width: 100%; max-width: 500px; margin-bottom: 20px;">
            
            <div style="padding:20px">

                <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="125px" AutoGenerateRows="False" CellPadding="4" DataKeyNames="Customer_ID" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None" OnItemUpdating="DetailsView1_ItemUpdating" OnItemUpdated="DetailsView1_ItemUpdated" OnItemCanceling="DetailsView1_ItemCanceling" OnModeChanged="DetailsView1_ModeChanged">
                <AlternatingRowStyle BackColor="White" />
                <CommandRowStyle BackColor="#D1DDF1" Font-Bold="True" />
                    <EditRowStyle BackColor="#2461BF" />
                <FieldHeaderStyle BackColor="#DEE8F5" Font-Bold="True" />
                <Fields>
                    <asp:BoundField DataField="Customer_ID" HeaderText="Customer_ID" InsertVisible="False" ReadOnly="True" SortExpression="Customer_ID" />
                    <asp:BoundField DataField="Customer_Name" HeaderText="Customer_Name" SortExpression="Customer_Name" />
                    <asp:BoundField DataField="Customer_Surname" HeaderText="Customer_Surname" SortExpression="Customer_Surname" />
                    <asp:BoundField DataField="Customer_Cellphone" HeaderText="Customer_Cellphone" SortExpression="Customer_Cellphone" />
                    <asp:BoundField DataField="Customer_Email" HeaderText="Customer_Email" SortExpression="Customer_Email" />
                    <asp:BoundField DataField="Customer_Password" HeaderText="Customer_Password" SortExpression="Customer_Password" />
                    <asp:BoundField DataField="Street_Name" HeaderText="Street_Name" SortExpression="Street_Name" />
                    <asp:BoundField DataField="Suburb" HeaderText="Suburb" SortExpression="Suburb" />
                    <asp:BoundField DataField="Town" HeaderText="Town" SortExpression="Town" />
                    <asp:BoundField DataField="Postal_Code" HeaderText="Postal_Code" SortExpression="Postal_Code" />
                    <asp:CommandField ShowEditButton="true" ShowCancelButton="true" Visible="false"/>
                </Fields>
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
            </asp:DetailsView>


            </div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConflictDetection="CompareAllValues" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" DeleteCommand="DELETE FROM [CUSTOMER] WHERE [Customer_ID] = @original_Customer_ID AND [Customer_Name] = @original_Customer_Name AND [Customer_Surname] = @original_Customer_Surname AND (([Customer_Cellphone] = @original_Customer_Cellphone) OR ([Customer_Cellphone] IS NULL AND @original_Customer_Cellphone IS NULL)) AND (([Customer_Email] = @original_Customer_Email) OR ([Customer_Email] IS NULL AND @original_Customer_Email IS NULL)) AND [Customer_Password] = @original_Customer_Password AND (([Street_Name] = @original_Street_Name) OR ([Street_Name] IS NULL AND @original_Street_Name IS NULL)) AND (([Suburb] = @original_Suburb) OR ([Suburb] IS NULL AND @original_Suburb IS NULL)) AND (([Town] = @original_Town) OR ([Town] IS NULL AND @original_Town IS NULL)) AND (([Postal_Code] = @original_Postal_Code) OR ([Postal_Code] IS NULL AND @original_Postal_Code IS NULL))" InsertCommand="INSERT INTO [CUSTOMER] ([Customer_Name], [Customer_Surname], [Customer_Cellphone], [Customer_Email], [Customer_Password], [Street_Name], [Suburb], [Town], [Postal_Code]) VALUES (@Customer_Name, @Customer_Surname, @Customer_Cellphone, @Customer_Email, @Customer_Password, @Street_Name, @Suburb, @Town, @Postal_Code)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT Customer_ID, Customer_Name, Customer_Surname, Customer_Cellphone, Customer_Email, Customer_Password, Street_Name, Suburb, Town, Postal_Code FROM CUSTOMER WHERE (Customer_Email = @email)" UpdateCommand="UPDATE [CUSTOMER] SET [Customer_Name] = @Customer_Name, [Customer_Surname] = @Customer_Surname, [Customer_Cellphone] = @Customer_Cellphone, [Customer_Email] = @Customer_Email, [Customer_Password] = @Customer_Password, [Street_Name] = @Street_Name, [Suburb] = @Suburb, [Town] = @Town, [Postal_Code] = @Postal_Code WHERE [Customer_ID] = @original_Customer_ID AND [Customer_Name] = @original_Customer_Name AND [Customer_Surname] = @original_Customer_Surname AND (([Customer_Cellphone] = @original_Customer_Cellphone) OR ([Customer_Cellphone] IS NULL AND @original_Customer_Cellphone IS NULL)) AND (([Customer_Email] = @original_Customer_Email) OR ([Customer_Email] IS NULL AND @original_Customer_Email IS NULL)) AND [Customer_Password] = @original_Customer_Password AND (([Street_Name] = @original_Street_Name) OR ([Street_Name] IS NULL AND @original_Street_Name IS NULL)) AND (([Suburb] = @original_Suburb) OR ([Suburb] IS NULL AND @original_Suburb IS NULL)) AND (([Town] = @original_Town) OR ([Town] IS NULL AND @original_Town IS NULL)) AND (([Postal_Code] = @original_Postal_Code) OR ([Postal_Code] IS NULL AND @original_Postal_Code IS NULL))">
                <DeleteParameters>
                    <asp:Parameter Name="original_Customer_ID" Type="Int32" />
                    <asp:Parameter Name="original_Customer_Name" Type="String" />
                    <asp:Parameter Name="original_Customer_Surname" Type="String" />
                    <asp:Parameter Name="original_Customer_Cellphone" Type="String" />
                    <asp:Parameter Name="original_Customer_Email" Type="String" />
                    <asp:Parameter Name="original_Customer_Password" Type="String" />
                    <asp:Parameter Name="original_Street_Name" Type="String" />
                    <asp:Parameter Name="original_Suburb" Type="String" />
                    <asp:Parameter Name="original_Town" Type="String" />
                    <asp:Parameter Name="original_Postal_Code" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="Customer_Name" Type="String" />
                    <asp:Parameter Name="Customer_Surname" Type="String" />
                    <asp:Parameter Name="Customer_Cellphone" Type="String" />
                    <asp:Parameter Name="Customer_Email" Type="String" />
                    <asp:Parameter Name="Customer_Password" Type="String" />
                    <asp:Parameter Name="Street_Name" Type="String" />
                    <asp:Parameter Name="Suburb" Type="String" />
                    <asp:Parameter Name="Town" Type="String" />
                    <asp:Parameter Name="Postal_Code" Type="String" />
                </InsertParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="Label1" Name="email" PropertyName="Text" />
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="Customer_Name" Type="String" />
                    <asp:Parameter Name="Customer_Surname" Type="String" />
                    <asp:Parameter Name="Customer_Cellphone" Type="String" />
                    <asp:Parameter Name="Customer_Email" Type="String" />
                    <asp:Parameter Name="Customer_Password" Type="String" />
                    <asp:Parameter Name="Street_Name" Type="String" />
                    <asp:Parameter Name="Suburb" Type="String" />
                    <asp:Parameter Name="Town" Type="String" />
                    <asp:Parameter Name="Postal_Code" Type="String" />
                    <asp:Parameter Name="original_Customer_ID" Type="Int32" />
                    <asp:Parameter Name="original_Customer_Name" Type="String" />
                    <asp:Parameter Name="original_Customer_Surname" Type="String" />
                    <asp:Parameter Name="original_Customer_Cellphone" Type="String" />
                    <asp:Parameter Name="original_Customer_Email" Type="String" />
                    <asp:Parameter Name="original_Customer_Password" Type="String" />
                    <asp:Parameter Name="original_Street_Name" Type="String" />
                    <asp:Parameter Name="original_Suburb" Type="String" />
                    <asp:Parameter Name="original_Town" Type="String" />
                    <asp:Parameter Name="original_Postal_Code" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

            <asp:Button ID="btnEditDetails" runat="server" Text="Edit Personal Details" OnClick="btnEditDetails_Click" />
        </div>
        <asp:Label ID="Label1" runat="server" Text="Label" Visible="false"></asp:Label>

        <div style="margin-bottom: 20px;">
            <asp:Button ID="btnViewSales" runat="server" Text="View Transaction History" OnClick="btnViewSales_Click" />
        </div>

        <div style="width: 100%; max-width: 800px;">
            <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Sale_ID" DataSourceID="SqlDataSource2" Enabled="False" ForeColor="#333333" GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                    <Columns>
                    
                        <asp:BoundField DataField="Customer_ID" HeaderText="Customer_ID" SortExpression="Customer_ID" />
                        <asp:BoundField DataField="Sale_ID" HeaderText="Sale_ID" ReadOnly="True" SortExpression="Sale_ID" />
                        <asp:BoundField DataField="Employee_ID" HeaderText="Employee_ID" SortExpression="Employee_ID" />
                        <asp:BoundField DataField="Sale_Total" HeaderText="Sale_Total" SortExpression="Sale_Total" DataFormatString="{0:C2}" />
                        <asp:BoundField DataField="Sale_Date" HeaderText="Sale_Date" SortExpression="Sale_Date" />
                        <asp:BoundField DataField="Sale_Time" HeaderText="Sale_Time" SortExpression="Sale_Time" />
                        <asp:BoundField DataField="Collection_Method" HeaderText="Collection_Method" SortExpression="Collection_Method" />
                    </Columns>
                <EditRowStyle BackColor="#2461BF" />
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" SelectCommand="SELECT Customer_ID, Sale_ID, Employee_ID, Sale_Total, Sale_Date, Sale_Time, Collection_Method FROM SALE WHERE (Customer_ID = @Customer_ID)">
                <SelectParameters>
                    <asp:ControlParameter ControlID="DetailsView1" Name="Customer_ID" PropertyName="SelectedValue" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>

        <div style="margin-bottom: 20px;">
            
            <asp:TextBox ID="txtSearch" runat="server" placeholder="Enter Sale ID" TextMode="Number"></asp:TextBox>
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnSearch" runat="server" Text="Search Sale Details" OnClick="btnSearch_Click" />
                &nbsp;&nbsp; &nbsp;&nbsp;
            <asp:Button ID="btnRefresh" runat="server" Text="Refresh" OnClick="btnRefresh_Click" />
        </div>

        <div style="margin-bottom: 20px;">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Sale_ID,Product_ID" DataSourceID="SqlDataSource3" ForeColor="#333333" GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:BoundField DataField="Sale_ID" HeaderText="Sale_ID" ReadOnly="True" SortExpression="Sale_ID" />
                    <asp:BoundField DataField="Product_ID" HeaderText="Product_ID" ReadOnly="True" SortExpression="Product_ID" />
                    <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                    <asp:BoundField DataField="description" HeaderText="description" SortExpression="description" />
                    <asp:BoundField DataField="Sale_Price" DataFormatString="{0:C2}" HeaderText="Sale_Price" SortExpression="Sale_Price" />
                    <asp:BoundField DataField="item_Quantity" HeaderText="item_Quantity" SortExpression="item_Quantity" />
                    <asp:BoundField DataField="total_Cost" DataFormatString="{0:C2}" HeaderText="total_Cost" SortExpression="total_Cost" />
                </Columns>
                <EditRowStyle BackColor="#2461BF" />
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" 
                SelectCommand="SELECT SALE_ITEMS.Sale_ID, SALE_ITEMS.Product_ID, PRODUCT.name, PRODUCT.description, SALE_ITEMS.total_Cost, SALE_ITEMS.item_Quantity, PRODUCT.Sale_Price FROM SALE_ITEMS INNER JOIN PRODUCT ON SALE_ITEMS.Product_ID = PRODUCT.Product_ID WHERE (SALE_ITEMS.Sale_ID = @Sale_ID)">
                <SelectParameters>
                    <asp:ControlParameter ControlID="GridView2" Name="Sale_ID" PropertyName="SelectedValue" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>

    </div>

    
</asp:Content>
