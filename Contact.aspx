<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Practice_1.Contact" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Link to Font Awesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="display: flex; justify-content: center; align-items: center; width: 100%; height: auto; padding: 20px;">
        <div style="width: 60%; background-color: #f3f3f3; padding: 20px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1);">
            <h2 style="text-align: center; color: #333;">Contact Information</h2>
            <hr style="border: 1px solid #ddd; margin: 10px 0 20px 0;">

            <!-- Contact Person -->
            <p style="display: flex; align-items: center; font-size: 18px; color: #333;">
                <i class="fas fa-user" style="margin-right: 10px; color: #007BFF;"></i>
                <strong>Contact Person: </strong> Mr S Dlomo (Manager)
            </p>

            <!-- Telephone -->
            <p style="display: flex; align-items: center; font-size: 18px; color: #333;">
                <i class="fas fa-phone-alt" style="margin-right: 10px; color: #28A745;"></i>
                <strong>Telephone: </strong> 0312607171
            </p>

            <!-- Email -->
            <p style="display: flex; align-items: center; font-size: 18px; color: #333;">
                <i class="fas fa-envelope" style="margin-right: 10px; color: #DC3545;"></i>
                <strong>Email: </strong> mungeziholdings@gmail.com
            </p>
        </div>
    </div>
</asp:Content>
