<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Practice_1.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .full-width-img {
            width: 100vw;
            height: 100vh;
            object-fit: cover;
        }
        .mid-width-img {
            width: 100%;
            height: 50vh;
            object-fit: cover;
        }
        html {
            scroll-behavior: smooth;
        }
        .feature-link {
            color: inherit;
            text-decoration: none;
        }
        .feature-link:hover {
            text-decoration: underline;
        }
        .process-section {
            display: flex;
            justify-content: space-around;
            align-items: flex-start;
            flex-wrap: wrap;
        }
        .process-item {
            flex: 1;
            min-width: 250px;
            max-width: 300px;
            margin: 15px;
            text-align: center;
        }
        .process-item img {
            width: 300px; /* Increased size */
            height: 300px; /* Increased size */
            object-fit: cover;
            border-radius: 15px; /* Slight border radius for better aesthetics */
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section>
        <img src="img/Image1.png" class="full-width-img" alt="Fast Food Shop Banner"/>
    </section>

    <section>
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <center>
                        <h2>Our Features</h2>
                        <p><b>Our 3 Primary Features -</b></p>
                    </center>
                </div>
            </div>

            <div class="row">
                <div class="col-md-4">
                    <center>
                        <img width="150px" src="img/Logo.jpg"/>
                        <h4><a href="#digital-menu" class="feature-link">Digital Menu</a></h4>
                        <p class="text-justify">Browse our extensive digital menu featuring a wide variety of delicious fast food options. From burgers to fries, we've got it all!</p>
                    </center>
                </div>

                <div class="col-md-4">
                    <center>
                        <img width="150px" src="img/Logo.jpg"/>
                        <h4><a href="#quick-ordering" class="feature-link">Quick Ordering</a></h4>
                        <p class="text-justify">Place your order quickly and easily through our user-friendly interface. Get your favorite meals with just a few clicks!</p>
                    </center>
                </div>

                <div class="col-md-4">
                    <center>
                        <img width="150px" src="img/Logo.jpg"/>
                        <h4><a href="#fast-delivery" class="feature-link">Fast Delivery</a></h4>
                        <p class="text-justify">Enjoy our speedy delivery service. We ensure your food reaches you hot and fresh, right at your doorstep!</p>
                    </center>
                </div>
            </div>
        </div>
    </section>

    <section>
        <img src="img/emp2.jpg" class="mid-width-img" alt="Fast Food Variety"/>
    </section>

    <section>
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <center>
                        <h2>Our Process</h2>
                        <p><b>We have a Simple 3 Step Process</b></p>
                    </center>
                </div>
            </div>

            <div class="process-section">
                <div class="process-item">
                    <img id="digital-menu" src="img/mainD.jpeg" alt="Digital Menu" />
                    <h4>Browse Menu</h4>
                    <p>Explore our diverse menu filled with mouthwatering options. From classic favorites to new specials, find something for every craving.</p>
                </div>

                <div class="process-item">
                    <img id="quick-ordering" src="img/orders.jpeg" alt="Quick Ordering" />
                    <h4>Place Order</h4>
                    <p>Select your desired items, customize as needed, and place your order with ease. Our system ensures accuracy and efficiency.</p>
                </div>

                <div class="process-item">
                    <img id="fast-delivery" src="img/enjoy.jpg" alt="Fast Delivery" />
                    <h4>Enjoy Your Meal</h4>
                    <p>Sit back and relax! Pick up your order at our restaurant or wait for our swift delivery. Satisfaction guaranteed with every bite!</p>
                </div>
            </div>
        </div>
    </section>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var links = document.querySelectorAll('.feature-link');
            links.forEach(function (link) {
                link.addEventListener('click', function (e) {
                    e.preventDefault();
                    var targetId = this.getAttribute('href').substring(1);
                    var targetElement = document.getElementById(targetId);
                    if (targetElement) {
                        targetElement.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                });
            });
        });
    </script>
</asp:Content>
