<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="InventoryManagement.aspx.cs" Inherits="Practice_1.InventoryManagement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <div style="padding-top:150px;">



    </div>

    <div style="padding-top:20px;">



    </div>
    <div style="padding-top: 20px; text-align: center; align-content: center;">


        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1" DataTextField="name" DataValueField="name" AutoPostBack="True"></asp:DropDownList>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" SelectCommand="SELECT [name] FROM [PRODUCT]"></asp:SqlDataSource>


    </div>



    <div style="display: flex; flex-direction: column; justify-content: center; align-items: center; width: 100%; padding: 20px;">

        <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="125px" AutoGenerateRows="False" CellPadding="4" DataKeyNames="Product_ID" DataSourceID="SqlDataSource2" ForeColor="#333333" GridLines="None" OnItemUpdated="DetailsView1_ItemUpdated" OnModeChanged="DetailsView1_ModeChanged">
            <AlternatingRowStyle BackColor="White" />
            <CommandRowStyle BackColor="#D1DDF1" Font-Bold="True" />
            <EditRowStyle BackColor="#2461BF" />
            <FieldHeaderStyle BackColor="#DEE8F5" Font-Bold="True" />
            <Fields>
                <asp:BoundField DataField="Product_ID" HeaderText="Product_ID" InsertVisible="False" ReadOnly="True" SortExpression="Product_ID" />
                <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                <asp:BoundField DataField="description" HeaderText="description" SortExpression="description" />
                <asp:BoundField DataField="available_Stock" HeaderText="available_Stock" SortExpression="available_Stock" />
                <asp:BoundField DataField="Sale_Price" HeaderText="Sale_Price" SortExpression="Sale_Price" />
                <asp:BoundField DataField="Reorder_Threshold" HeaderText="Reorder_Threshold" SortExpression="Reorder_Threshold" />
                <asp:BoundField DataField="Archive_Status" HeaderText="Archive_Status" SortExpression="Archive_Status" />

                
                <asp:CommandField ShowEditButton="true" ShowCancelButton="true" Visible="false"/>
            </Fields>
            <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#EFF3FB" />
        </asp:DetailsView>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConflictDetection="CompareAllValues" ConnectionString="<%$ ConnectionStrings:G17Wst2024ConnectionString %>" DeleteCommand="DELETE FROM [PRODUCT] WHERE [Product_ID] = @original_Product_ID AND [name] = @original_name AND [description] = @original_description AND [available_Stock] = @original_available_Stock AND [Sale_Price] = @original_Sale_Price AND [Reorder_Threshold] = @original_Reorder_Threshold AND (([Archive_Status] = @original_Archive_Status) OR ([Archive_Status] IS NULL AND @original_Archive_Status IS NULL))" InsertCommand="INSERT INTO [PRODUCT] ([name], [description], [available_Stock], [Sale_Price], [Reorder_Threshold], [Archive_Status]) VALUES (@name, @description, @available_Stock, @Sale_Price, @Reorder_Threshold, @Archive_Status)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [PRODUCT] WHERE ([name] = @name)" UpdateCommand="UPDATE [PRODUCT] SET [name] = @name, [description] = @description, [available_Stock] = @available_Stock, [Sale_Price] = @Sale_Price, [Reorder_Threshold] = @Reorder_Threshold, [Archive_Status] = @Archive_Status WHERE [Product_ID] = @original_Product_ID AND [name] = @original_name AND [description] = @original_description AND [available_Stock] = @original_available_Stock AND [Sale_Price] = @original_Sale_Price AND [Reorder_Threshold] = @original_Reorder_Threshold AND (([Archive_Status] = @original_Archive_Status) OR ([Archive_Status] IS NULL AND @original_Archive_Status IS NULL))">
            <DeleteParameters>
                <asp:Parameter Name="original_Product_ID" Type="Int32" />
                <asp:Parameter Name="original_name" Type="String" />
                <asp:Parameter Name="original_description" Type="String" />
                <asp:Parameter Name="original_available_Stock" Type="Int32" />
                <asp:Parameter Name="original_Sale_Price" Type="Decimal" />
                <asp:Parameter Name="original_Reorder_Threshold" Type="Int32" />
                <asp:Parameter Name="original_Archive_Status" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="name" Type="String" />
                <asp:Parameter Name="description" Type="String" />
                <asp:Parameter Name="available_Stock" Type="Int32" />
                <asp:Parameter Name="Sale_Price" Type="Decimal" />
                <asp:Parameter Name="Reorder_Threshold" Type="Int32" />
                <asp:Parameter Name="Archive_Status" Type="String" />
            </InsertParameters>
            <SelectParameters>
                <asp:ControlParameter ControlID="DropDownList1" Name="name" PropertyName="SelectedValue" Type="String" />
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="name" Type="String" />
                <asp:Parameter Name="description" Type="String" />
                <asp:Parameter Name="available_Stock" Type="Int32" />
                <asp:Parameter Name="Sale_Price" Type="Decimal" />
                <asp:Parameter Name="Reorder_Threshold" Type="Int32" />
                <asp:Parameter Name="Archive_Status" Type="String" />
                <asp:Parameter Name="original_Product_ID" Type="Int32" />
                <asp:Parameter Name="original_name" Type="String" />
                <asp:Parameter Name="original_description" Type="String" />
                <asp:Parameter Name="original_available_Stock" Type="Int32" />
                <asp:Parameter Name="original_Sale_Price" Type="Decimal" />
                <asp:Parameter Name="original_Reorder_Threshold" Type="Int32" />
                <asp:Parameter Name="original_Archive_Status" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <asp:Button ID="Button1" runat="server" Text="Edit Inventory Details" OnClick="Button1_Click" />
    </div>

    </asp:Content>
