<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Home(old).aspx.vb" Inherits="Metacore_demo.Home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <style>
        /* HOME PAGE */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        #navbar .current {
            color: darkorange;
        }

        nav a {
            color: white;
            text-decoration: none;
        }

            nav a:hover {
                background: BLACK;
                color: darkorange;
                transform: scale(1.2);
            }

        body {
            font-family: 'Segoe UI', Tahoma, Verdana, Geneva, Tahoma, sans-serif;
            line-height: 1.7em; /* Removed extra hyphen here */
            background-color: white;
            color: #333;
        }

        a {
            color: aqua;
            text-decoration: none;
        }

        h1, h2, h3 {
            padding-bottom: 20px;
        }

        nav {
            background-color: #333;
            color: aliceblue;
            overflow: auto;
        }


            nav a {
                color: white;
            }

            nav h1 {
                display: inline-block;
                padding: 20px;
            }

        #navbar ul {
            list-style: none;
            float: right;
        }

            #navbar ul li {
                float: left;
            }

                #navbar ul li a {
                    display: block;
                    padding: 20px;
                    text-align: center;
                }

                    #navbar ul li a:hover {
                        background: #444;
                        color: palevioletred;
                    }



        /*
.book {
    background-color: darkorange;
    width: fit-content;
    border-radius: 5%; 
    padding: 0px; 
    display: inline-block; 
}

.book a {
    text-decoration: none; 
    color: BLACK; 
}
*/
        .book a {
            text-decoration: none;
            color: #3; /* Set the text color to the original blue color */
            font-weight: bold; /* Optional: Set the font weight */
            display: inline-block;
            transition: text-shadow 0.3s ease-in-out; /* Add a transition effect to the text-shadow property */
        }

            .book a:hover {
                text-shadow: 0 0 10px #3498db, 0 0 20px #3498db, 0 0 30px #3498db; /* Adjust the text-shadow on hover for a glowing effect */
            }

        .container {
            margin: auto;
            max-width: 2500px;
            overflow: auto;
            padding: 0 30px;
        }

        #showcase {
            background: url("../home-imgs/ht-1.jpg") no-repeat center;
            color: white;
            height: 575px;
            padding: 60px 0;
            background-size: cover;
            text-align: center;
        }

        .showcase-content {
            max-width: 800px;
            margin: auto;
            padding-top: 180px;
            color: black;
        }

        .text-primary {
            color: darkorange;
            font-size: 40px;
            animation: colorChange 3s infinite alternate;
        }

        .text-primary2 {
            color: white;
            font-size: 40px;
            text-shadow: 0 0 10px rgba(255, 255, 255, 0.8), 0 0 20px rgba(255, 255, 255, 0.8), 0 0 30px rgba(255, 255, 255, 0.8);
            animation: shadowMove 2s infinite alternate;
        }

        @keyframes colorChange {
            from {
                color: darkorange;
            }

            to {
                color: #bb344b; /* Change to the desired end color */
            }
        }

        @keyframes shadowMove {
            from {
                text-shadow: 0 0 10px rgba(255, 255, 255, 0.8), 0 0 20px rgba(255, 255, 255, 0.8), 0 0 30px rgba(255, 255, 255, 0.8);
            }

            to {
                text-shadow: 0 0 10px rgba(255, 255, 255, 0), 0 0 20px rgba(255, 255, 255, 0), 0 0 30px rgba(255, 255, 255, 0);
            }
        }

        .text-secondary {
            font-size: 18px;
            color: white;
            font-style: normal;
            margin-top: 10px;
            animation: splashAnimation 8s infinite; /* Adjust the duration and other properties as needed */
        }

        @keyframes splashAnimation {
            0% {
                transform: translateY(0);
                opacity: 0;
            }

            50% {
                transform: translateY(-10px);
                opacity: 1;
            }

            100% {
                transform: translateY(0);
                opacity: 0;
            }
        }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            margin-top: 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

            .btn:hover {
                background-color: #0056b3;
            }

        .bg-dark {
            background-color: #333;
        }

        #home-info {
            height: 400px;
        }

            #home-info .info-img {
                float: left;
                width: 50%;
                background: url("../home-imgs/ht-2.jpg") no-repeat center;
                background-size: cover; /* Change background-size to cover for zooming out effect */
                min-height: 100%;
            }

            #home-info .info-content {
                float: right;
                width: 50%;
                height: 100%;
                text-align: center;
                font-size: 17px;
                padding: 100px 30px;
                overflow: hidden;
                background: url("../home-imgs/ht-3.jpg");
                background-size: cover; /* Change background-size to cover for zooming out effect */
            }

        .box {
            float: left;
            width: 33.3%;
            padding: 2px;
            text-align: center;
        }

            .box i {
                margin-bottom: 10px;
            }

        .bg-light {
            background-color: #f4f4f4;
        }

        .bg-dark {
            background-color: #3333;
        }

        #features {
            overflow: hidden;
            background-color: #f9f9f9;
        }

        .bg-primary {
            background: #333;
            background: #f7c08a;
        }

        .logo {
            float: left; /* Align the logo to the left */
        }

        .bg-light p {
            background-color: #f8f9fa; /* or any other light color */
            padding: 10px; /* adjust padding as needed */
            text-align: justify;
        }

        .bg-dark p {
            padding: 23px; /* adjust padding as needed */
            text-align: justify;
        }

        footer {
            background-color: #333;
            color: #fff;
            padding: 15px 0;
        }

        .footer-container {
            display: flex;
            justify-content: space-around;
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-item {
            text-align: center;
        }

            .footer-item h3 {
                font-size: 1.2em;
                margin-bottom: 10px;
            }

            .footer-item p {
                font-size: 0.9em;
            }

        .social-icon {
            display: flex;
            align-items: center;
        }

            .social-icon i {
                margin-right: 10px; /* Adjust the spacing between the icon and the text */
            }

        input[type="email"] {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            box-sizing: border-box;
        }

        button {
            background-color: #4caf50;
            color: #fff;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

            button:hover {
                background-color: #45a049;
            }

        /* about info ( ABOUT PAGE) */
        body {
            margin: 0;
            overflow-x: hidden;
        }

        .footer {
            background: #333; /* Change background color to black */
            padding: 30px 0;
            font-family: 'Play', sans-serif;
            text-align: center;
        }

            .footer .row {
                width: 100%;
                padding: 0.6% 0;
                color: #fff; /* Change text color to white */
                font-size: 0.8em;
            }

                .footer .row a {
                    text-decoration: none;
                    color: #fff;
                    transition: 0.5s;
                }

                    .footer .row a:hover {
                        color: #ffa500; /* Change hover color to orange */
                    }

                .footer .row ul {
                    width: 100%;
                }

                    .footer .row ul li {
                        display: inline-block;
                        margin: 0 30px;
                    }

                .footer .row a i {
                    font-size: 2em;
                    margin: 0 1%;
                }

        @media (max-width: 320px) {
            .footer {
                text-align: left;
                padding: 5%;
            }

                .footer .row ul li {
                    display: block;
                    margin: 10px 0;
                    text-align: left;
                }

                .footer .row a i {
                    margin: 0 3%;
                }
        }

        #navbar input[type="text"] {
            margin-top: 15px;
            padding: 10px;
            margin-right: 18px;
            border: none;
            margin-left: 50px;
            border-radius: 5px;
        }

        #navbar button {
            padding: 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            background-color: #007bff;
            color: white;
        }

            #navbar button:hover {
                background-color: #0056b3;
            }

        .text-prima1 {
            color: coral; /* Change color to coral */
            font-size: 40px;
            white-space: nowrap;
            overflow: hidden;
            animation: marqueeAnimation 5s linear infinite, colorChange 3s infinite;
        }

        @keyframes marqueeAnimation {
            0% {
                transform: translateX(100%);
            }

            100% {
                transform: translateX(-100%);
            }
        }

        @keyframes colorChange {
            0% {
                color: darkorange;
            }

            100% {
                color: coral;
            }
        }
    </style>
    <script src="https://kit.fontawesome.com/f053724555.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" />
    <title>Hotel-Demo</title>
</head>
<body>
    <header>
        <nav id="navbar">
            <div class="container">
                <h1 class="logo"><a href="Home.aspx">Hotel-Demo</a></h1>
                <ul>
                    <li><a class="current" href="Home.aspx">Home</a></li>
                    <li><a href="About.aspx">Rooms</a></li>
                    <li><a href="Dining.aspx">Dining</a></li>
                    <li><a href="Amenities.aspx">Amenities</a></li>
                    <li><a href="Events.aspx">Events</a></li>
                    <li><a href="Media.aspx">Media</a></li>
                    <li><a href="Media.aspx">Offers</a></li>
                    <li class="book"><a href="Signup.aspx">Book now</a></li>
                    <input type="text" id="searchBar" placeholder="Search" />
                    <button type="button" onclick="searchFunction()">Search</button>
                </ul>
            </div>
        </nav>
        <div id="showcase">
            <div class="container">
                <div class="showcase-content">
                    <h1><span class="text-primary">Enjoy </span><span class="text-primary2">Your Stay</span></h1>
                    <p><span class="text-secondary">"Indulge in Unmatched Elegance: Where Every Stay is a Symphony of Comfort and Luxury."</span></p>
                    <a class="btn" href="about.html">About our Hotel</a>
                </div>
            </div>
        </div>
    </header>
    <section id="home-info" class="bg-white">
        <div class="info-img"></div>
        <div class="info-content">
            <h2 style="color: white"><span class="text-prima1">The History</span> of our hotel</h2>
            <p style="color: white">
                Founded in 1985, our hotel has a rich history of providing exceptional hospitality. From humble beginnings, we've evolved into a luxurious retreat, blending modern comfort with timeless elegance. Over decades, we've hosted countless guests, creating cherished memories and establishing our legacy as a beacon of warmth and sophistication.
            </p>
            <a href="about.aspx" class="btn btn-light">Read More</a>
        </div>
    </section>

    <section id="features">
        <div class="box bg-light">
            <br />
            <i class="fas fa-utensils fa-3x"></i>
            <h3>Free Meals</h3>
            <p>Indulge in a delightful stay with us, where great stays are complemented by exceptional flavors. Delight in complimentary meals, as we're pleased to treat our guests. Immerse yourself in a delectable journey starting with our complimentary breakfast, meticulously crafted to kickstart your day with a burst of flavors and energy. Relish the culinary experience, making your stay truly special with us.</p>
        </div>
        <div class="box bg-dark">
            <br />
            <i class="fas fa-dumbbell fa-3x"></i>
            <h3>Fitness</h3>
            <p>Experience an elevated stay at our Fitness Oasis, boasting cutting-edge facilities to rejuvenate your body and mind. Our fully equipped gym and personalized workout spaces cater to diverse fitness preferences, be it cardio, strength training, or tranquil yoga sessions. We're dedicated to enhancing your well-being and ensuring your stay aligns seamlessly with your lifestyle. Stay active, stay vibrant, and amplify your experience with us.</p>
        </div>
        <div class="box bg-light">
            <br />
            <i class="fas fa-bath fa-3x"></i>
            <h3>Utilities</h3>
            <p>We prioritize seamless living with our utilities hub, providing everything you need at your fingertips. From high-speed Wi-Fi to easily accessible charging stations, our thoughtful selection ensures a hassle-free stay. Embrace the convenience of in-room amenities, creating a home away from home. Our Utilities Hub enhances your comfort, allowing you to focus on what truly matters during your stay. Enjoy the ease of living, seamlessly integrated into your experience with us.</p>
        </div>
    </section>

    <footer>
        <div class="footer">
            <div class="row">
                <a href="#"><i class="fa fa-facebook"></i></a>
                <a href="#"><i class="fa fa-instagram"></i></a>
                <a href="#"><i class="fa fa-youtube"></i></a>
                <a href="#"><i class="fa fa-twitter"></i></a>
            </div>

            <div class="row">
                <ul>
                    <li><a href="#">Contact us</a></li>
                    <li><a href="#">Our Services</a></li>
                    <li><a href="#">Privacy Policy</a></li>
                    <li><a href="#">Terms & Conditions</a></li>
                    <li><a href="#">Career</a></li>
                </ul>
            </div>

            <div class="row">
                123 Main StreetCityville, State 54321 Countryland
            </div>
        </div>
    </footer>
    <form id="form1" runat="server">
    </form>
    <script>
        function searchFunction() {
            var searchTerm = document.getElementById("searchBar").value;
            // Add your search logic here
            alert("Search term: " + searchTerm);
    </script>
    
</body>

</html>
