<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" 
    CodeBehind="About.aspx.cs" Inherits="Practice_1.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
    <div style="display: flex; justify-content: center; align-items: center; width: 100%; height: auto; padding: 20px;">
        <div style="width: 60%; background-color: #f3f3f3; padding: 20px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1);">
            <h2 style="text-align: center; color: #333;">Brite Sparx Cafe</h2>
            <hr style="border: 1px solid #ddd; margin: 10px 0 20px 0;">

                <section>
                    <div style="text-align: center">
                        <h2>
                            About Us
                        </h2>
                    </div>
            
                    Brite Sparx Café, located in the Makhabane Shopping Centre, is a convenience store that uses a point of sale and inventory management system to 
                    sell basic goods and prepare fast food. Primarily serving students around the Westville campus, it aims to enhance efficiency by implementing an 
                    online ordering system, driven by the COVID-19 pandemic. This will enable online sales and deliveries while improving inventory management and 
                    allowing for trend analysis of popular products.
                </section>
               
                <section>
                    <div class="row">
                        <div class="col-md-5">
                            <h2 style="text-align: center">
                                Address
                            </h2>
                            <ul>
                                <li>Business Name: Brite Sparx Café</li>
                                <li> Address: 54 University Road</li>
                                <li> Town/City :Durban</li>
                                <li>Suburb :Westville</li>
                                <li>Postal Code : 3629</li>
                            </ul>
                        </div>
                
                        
                        <div class="col-md-6">
                            <h2 style="text-align: center">
                                Geo-Location
                            </h2>

                              <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3461.585065852218!2d30.944870475545155!3d-29.818529675038132!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x1ef701e4bcaf7945%3A0xe1e04f1fadcb37a9!2sMakhabane%20Shopping%20Centre!5e0!3m2!1sen!2sza!4v1725732467263!5m2!1sen!2sza" width="400" height="300" style="border:0;" allowfullscreen="" loading="lazy"></iframe>

                        </div>
                    </div>
                </section>
                
        </div>
    </div>
</asp:Content>
