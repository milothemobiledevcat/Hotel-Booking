<%@ Page Language="vb" MaintainScrollPositionOnPostback="true" AutoEventWireup="false" CodeBehind="Rooms.aspx.vb" Inherits="Metacore_demo.Rooms" %>

<!DOCTYPE html>

<html>

<head>
    <title>Hotel-Demo Room's List</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <link href="https://fonts.googleapis.com/css?family=Nunito+Sans:200,300,400,600,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../Assets2/css/open-iconic-bootstrap.min.css" />
    <link rel="stylesheet" href="../Assets2/css/animate.css" />

    <link rel="stylesheet" href="../Assets2/css/owl.carousel.min.css" />
    <link rel="stylesheet" href="../Assets2/css/owl.theme.default.min.css" />
    <link rel="stylesheet" href="../Assets2/magnific-popup.css" />

    <link rel="stylesheet" href="../Assets2/css/aos.css" />

    <link rel="stylesheet" href="../Assets2/css/ionicons.min.css" />

    <link rel="stylesheet" href="../Assets2/css/bootstrap-datepicker.css" />
    <link rel="stylesheet" href="../Assets2/css/jquery.timepicker.css" />


    <link rel="stylesheet" href="../Assets2/css/flaticon.css" />
    <link rel="stylesheet" href="../Assets2/css/icomoon.css" />
    <link rel="stylesheet" href="../Assets2/css/style.css" />
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
        }

        .container {
            margin-top: 20px;
        }

        .card {
            border: none;
            transition: transform 0.3s;
        }

            .card:hover {
                transform: scale(1.05);
            }

        .card-img-top {
            border-top-left-radius: 8px;
            border-top-right-radius: 8px;
        }

        .card-title {
            font-size: 1.25rem;
            font-weight: bold;
        }

        .card-text {
            font-size: 0.9rem;
        }

        .btn-primary {
            background-color: #007bff;
            border-color: #007bff;
        }

            .btn-primary:hover {
                background-color: #0056b3;
                border-color: #0056b3;
            }

        .card {
            border: 1px solid #ddd; /* Add a 1px solid border with a light gray color */
            border-radius: 8px; /* Add border-radius for rounded corners */
            overflow: hidden; /* Ensure that the border doesn't extend beyond the card */
        }
    </style>

</head>
<body>
<form id="form1" runat="server">
    <nav class="navbar navbar-expand-lg navbar-dark ftco_navbar bg-dark ftco-navbar-light" id="ftco-navbar">
        <div class="container">
            <a class="navbar-brand" href="index.html">Hotel<span>Demo</span></a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#ftco-nav" aria-controls="ftco-nav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="oi oi-menu"></span>Menu
            </button>

            <div class="collapse navbar-collapse" id="ftco-nav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item"><a href="Home.Aspx" class="nav-link">Home</a></li>
                    <li class="nav-item active"><a href="rooms.html" class="nav-link">Our Rooms</a></li>
                    <li class="nav-item"><a href="restaurant.html" class="nav-link">Restaurant</a></li>
                    <li class="nav-item"><a href="about.html" class="nav-link">About Us</a></li>
                    <li class="nav-item"><a href="blog.html" class="nav-link">Blog</a></li>
                    <li class="nav-item"><a href="contact.html" class="nav-link">Contact</a></li>
                </ul>

                <asp:Label ID="lbluser" runat="server" CssClass="navbar-text" style="font-weight: bold; color: green;"></asp:Label>

                <asp:LinkButton ID="btnLogout" runat="server" CssClass="nav-link" OnClick="btnLogout_Click">Logout</asp:LinkButton>
            </div>
        </div>
    </nav>



    <!-- END nav -->
    <div class="hero-wrap" style="background-image: url('../Assets2/images/bg_3.jpg');">
        <div class="overlay"></div>
        <div class="container">
            <div class="row no-gutters slider-text d-flex align-itemd-center justify-content-center">
                <div class="col-md-9 ftco-animate text-center d-flex align-items-end justify-content-center">
                    <div class="text">
                        <p class="breadcrumbs mb-2"><span class="mr-2"><a href="index.html">Home</a></span> <span>Restaurant</span></p>
                        <h1 class="mb-4 bread">Rooms</h1>
                    </div>
                </div>
            </div>
        </div>
    </div>


    <section class="ftco-section ftco-no-pb ftco-room">
        <div class="container-fluid px-0">
            <div class="row no-gutters justify-content-center mb-5 pb-3">
                <div class="col-md-7 heading-section text-center ftco-animate">
       <%--             <span class="subheading">Harbor Lights Rooms</span>--%>
                    <h2 class="mb- mt-3">Hotel Master's Rooms</h2>
                </div>
            </div>
        </div>

        <div class="container md-10">
            <form>
                <div class="form-row">
                    <div class="form-group col-2 md-4">
                        <label for="city">Select Location</label>
                        <select id="city" class="form-control">
                            <!-- Add city options here -->
                            <option value="city1">General Trias</option>
                            <option value="city2">City 2</option>
                            <!-- Add more cities as needed -->
                        </select>
                    </div>
                    <div class="form-group col-2 md-4">
                        <label for="search">Search</label>
                        <div class="input-group">
                            <input type="text" class="form-control" id="search" placeholder="Enter your search term">
                            <div class="input-group-append">
                                <span class="input-group-text">
                                    <i class="fa fa-search"></i>
                                </span>
                            </div>
                        </div>
                    </div>

                    <div class="form-group col-2-md-2">
                        <label for="checkIn">Check In Date</label>
                        <input type="date" class="form-control" id="checkIn">
                    </div>

                    <div class="form-group col-2 -md-2">
                        <label for="checkOut">Check Out Date</label>
                        <input type="date" class="form-control" id="checkOut">
                    </div>

                    <div class="form-group col-2 md-2">
                        <label for="adults">Number of Adults</label>
                        <input type="number" class="form-control" id="adults" min="1" value="1">
                    </div>

                    <div class="form-group col-2 md-2">
                        <label for="children">Number of Children</label>
                        <input type="number" class="form-control" id="children" min="0" value="0">
                    </div>
                </div>
            </form>
        </div>

        <br />


        <!-- Filters Section and Rooms Side by Side -->
        <div class="container-fluid filter-section">
            <div class="container">

                <div class=" d-flex">
                    <!-- Filters Column -->
                    <div class="col-md-2" id="FilterRoomID">
                        <label style="font-weight: bold; color: #333;">Advance Filters</label>
                        <label style="font-weight: bold; color: #333; font-size: 10px; margin-bottom: 8px; display: block;">Choose a filter:</label>
                        <div>
              <form>

                                <div>
                                    <label id="bedPrefLabel" style="font-weight: bold; color: #333;">Bed Preference</label>
                                    <div class="form-group" id="bedPreference">
                                        <asp:CheckBoxList ID="chkBedPreference" runat="server" DataTextField="BedTypeName" DataValueField="BedTypeName" RepeatDirection="Vertical" AutoPostBack="True"></asp:CheckBoxList>
                                    </div>
                                </div>

                                <label id="propertyTypeLabel" style="font-weight: bold; color: #333;">Property Type</label>
                                <div class="form-group" id="propertyType">
                                    <div class="checkbox-group">
                                        <div class="form-group" id="Property">
                                            <asp:CheckBoxList ID="chkPropertyType" runat="server" DataTextField="TypeName" DataValueField="TypeName" AutoPostBack="True"></asp:CheckBoxList>
                                        </div>
                                    </div>
                                </div>
                                
                                <label id="mealsLabel" style="font-weight: bold; color: #333;">Meals</label>
                                <div class="form-group" id="meals">
                                    <div class="checkbox-group">
                                        <div class="form-group" id="Meals">
                                            <asp:CheckBoxList ID="chkMeals" runat="server" DataTextField="MealName" DataValueField="MealName" AutoPostBack="True"></asp:CheckBoxList>
                                        </div>
                                    </div>
                                </div>
                                
                                <label id="roomFacilitiesLabel" style="font-weight: bold; color: #333;">Room Facilities</label>
                                <div class="form-group" id="roomFacilities">
                                    <div class="checkbox-group">
                                        <div class="form-group" id="RoomFacil">
                                            <asp:CheckBoxList ID="chkRoomFacilities" runat="server" DataTextField="RoomFacilityName" DataValueField="RoomFacilityName" AutoPostBack="True"></asp:CheckBoxList>
                                        </div>
                                    </div>
                                </div>
                            </form>

                        </div>
                    </div>
                           </form>
                    <div class="col-md-10">
                        <div class="row">
                            <asp:Repeater ID="hotelRepeater" runat="server">
                                <ItemTemplate>
                                    <div class="col-md-4 mb-4">
                                        <div class="card">
                                            <img src='data:image/png;base64,<%# Convert.ToBase64String(Eval("ImagePath")) %>' alt="Hotel Image" />
                                            <div class="card-body">
                                                <p1 class="card-title"><%# Eval("HotelName") %></p1>
                                                <p class="card-text">Property Type: <%# Eval("PropertyType") %></p>
                                                <p class="card-text">Facilities: <%# Eval("Facilities") %></p>
                                                <p class="card-text">Meals: <%# Eval("Meals") %></p>
                                                <p class="card-text">Room Facilities: <%# Eval("RoomFacilities") %></p>
                                                <p class="card-text">Bed Preference: <%# Eval("BedPreference") %></p>
                                                <p class="card-text">Location: <%# Eval("Location") %></p>
                                                <p class="card-text">Price: <%# Eval("Price") %></p>
                                                <p class="card-text">Ratings: <%# Eval("Ratings") %></p>
                                                <a href='Booking_Process.aspx?HotelID=<%# Eval("HotelID") %>'  class="btn btn-primary">Inquire Now</a>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
                </div>
    </section>


    <footer class="ftco-footer ftco-section img" style="background-image: url(../Assets2/images/bg_4.jpg);">
        <div class="overlay"></div>
        <div class="container">
            <div class="row mb-5">
                <div class="col-md">
                    <div class="ftco-footer-widget mb-4">
                        <h2 class="ftco-heading-2">Harbor Lights</h2>
                        <p>Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, there live the blind texts.</p>
                        <ul class="ftco-footer-social list-unstyled float-md-left float-lft mt-5">
                            <li class="ftco-animate"><a href="#"><span class="icon-twitter"></span></a></li>
                            <li class="ftco-animate"><a href="#"><span class="icon-facebook"></span></a></li>
                            <li class="ftco-animate"><a href="#"><span class="icon-instagram"></span></a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-md">
                    <div class="ftco-footer-widget mb-4 ml-md-5">
                        <h2 class="ftco-heading-2">Useful Links</h2>
                        <ul class="list-unstyled">
                            <li><a href="#" class="py-2 d-block">Blog</a></li>
                            <li><a href="#" class="py-2 d-block">Rooms</a></li>
                            <li><a href="#" class="py-2 d-block">Amenities</a></li>
                            <li><a href="#" class="py-2 d-block">Gift Card</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-md">
                    <div class="ftco-footer-widget mb-4">
                        <h2 class="ftco-heading-2">Privacy</h2>
                        <ul class="list-unstyled">
                            <li><a href="#" class="py-2 d-block">Career</a></li>
                            <li><a href="#" class="py-2 d-block">About Us</a></li>
                            <li><a href="#" class="py-2 d-block">Contact Us</a></li>
                            <li><a href="#" class="py-2 d-block">Services</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-md">
                    <div class="ftco-footer-widget mb-4">
                        <h2 class="ftco-heading-2">Have a Questions?</h2>
                        <div class="block-23 mb-3">
                            <ul>
                                <li><span class="icon icon-map-marker"></span><span class="text">203 Fake St. Mountain View, San Francisco, California, USA</span></li>
                                <li><a href="#"><span class="icon icon-phone"></span><span class="text">+2 392 3929 210</span></a></li>
                                <li><a href="#"><span class="icon icon-envelope"></span><span class="text">info@yourdomain.com</span></a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12 text-center">

                    <p>
                        <!-- Link back to Colorlib can't be removed. Template is licensed under CC BY 3.0. -->
                        Copyright &copy;<script>document.write(new Date().getFullYear());</script>
                        All rights reserved | This template is made with <i class="icon-heart color-danger" aria-hidden="true"></i>by <a href="https://colorlib.com" target="_blank">Colorlib</a>
                        <!-- Link back to Colorlib can't be removed. Template is licensed under CC BY 3.0. -->
                    </p>
                </div>
            </div>
        </div>
    </footer>



    <!-- loader -->
    <div id="ftco-loader" class="show fullscreen">
        <svg class="circular" width="48px" height="48px">
            <circle class="path-bg" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke="#eeeeee" />
            <circle class="path" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke-miterlimit="10" stroke="#F96D00" />
        </svg>
    </div>


    <script src="../Assets2/js/jquery.min.js"></script>
    <script src="../Assets2/js/jquery-migrate-3.0.1.min.js"></script>
    <script src="../Assets2/js/popper.min.js"></script>
    <script src="../Assets2/js/bootstrap.min.js"></script>
    <script src="../Assets2/js/jquery.easing.1.3.js"></script>
    <script src="../Assets2/js/jquery.waypoints.min.js"></script>
    <script src="../Assets2/js/jquery.stellar.min.js"></script>
    <script src="../Assets2/js/owl.carousel.min.js"></script>
    <script src="../Assets2/js/jquery.magnific-popup.min.js"></script>
    <script src="../Assets2/js/aos.js"></script>
    <script src="../Assets2/js/jquery.animateNumber.min.js"></script>
    <script src="../Assets2/js/bootstrap-datepicker.js"></script>
    <script src="../Assets2/js/scrollax.min.js"></script>
    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBVWaKrjvy3MaE7SQ74_uJiULgl1JY0H2s&sensor=false"></script>
    <script src="../Assets2/js/google-map.js"></script>
    <script src="../Assets2/js/main.js"></script>

    <script>
        function img_pathUrl(input) {
            // Assuming that the input.files[0] contains the selected file
            var imagePath = (window.URL ? URL : webkitURL).createObjectURL(input.files[0]);

            // Set the src attribute of the first img element on the page
            $("img:first").attr('src', imagePath || 'path/to/placeholder-image.jpg');
        }

        $(document).ready(function () {
            $("#bedPrefLabel").click(function () {
                $("#bedPreference").slideToggle();
            });

            $("#propertyTypeLabel").click(function () {
                $("#propertyType").slideToggle();
            });


            $("#facilitiesLabel").click(function () {
                $("#facilities").slideToggle();
            });

            $("#mealsLabel").click(function () {
                $("#meals").slideToggle();
            });

            $("#roomFacilitiesLabel").click(function () {
                $("#roomFacilities").slideToggle();
            });

            function filterAndSortCards() {
                // Get selected values from checkboxes
                var selectedBedPreferences = $('#chkBedPreference input:checked').map(function () {
                    return this.value;
                }).get();

                var selectedPropertyTypes = $('#chkPropertyType input:checked').map(function () {
                    return this.value;
                }).get();

                var selectedMeals = $('#chkMeals input:checked').map(function () {
                    return this.value;
                }).get();

                var selectedRoomFacilities = $('#chkRoomFacilities input:checked').map(function () {
                    return this.value;
                }).get();

                // Loop through each card and check if it matches the selected criteria
                $('.card').each(function () {
                    var card = $(this);
                    var bedPreference = card.find('.bedPreference').text();
                    var propertyType = card.find('.propertyType').text();
                    var meals = card.find('.meals').text();
                    var roomFacilities = card.find('.roomFacilities').text();

                    // Show or hide the card based on selected criteria
                    if (
                        selectedBedPreferences.includes(bedPreference) &&
                        selectedPropertyTypes.includes(propertyType) &&
                        selectedMeals.includes(meals) &&
                        selectedRoomFacilities.includes(roomFacilities)
                    ) {
                        card.show();
                    } else {
                        card.hide();
                    }
                });
            }

            // Attach the function to the change event of checkboxes
            $('#chkBedPreference input, #chkPropertyType input, #chkMeals input, #chkRoomFacilities input').change(function () {
                filterAndSortCards();
            });


            $("#FilterRoomID").find("input[type='checkbox']").css('margin-right', '.5em');
            $("#FilterRoomID").find("label").addClass('text-wrap')
            console.log($("#FilterRoomID").find("label"))
        });

    //    $('.inquire-button').on('click', function () {
    //        // Get the data attributes from the clicked button
    //        var hotelName = $(this).data('hotel-name');
    //        var propertyType = $(this).data('property-type');
    //        var facilities = $(this).data('facilities');
    //        var meals = $(this).data('meals');
    //        var roomFacilities = $(this).data('room-facilities');
    //        var bedPreference = $(this).data('bed-preference');
    //        var location = $(this).data('location');
    //        var price = $(this).data('price');
    //        var ratings = $(this).data('ratings');

    //        // Construct the query string with the data
    //        var queryString =
    //            '?hotelName=' + hotelName +
    //            '&propertyType=' + propertyType +
    //            '&facilities=' + facilities +
    //            '&meals=' + meals +
    //            '&roomFacilities=' + roomFacilities +
    //            '&bedPreference=' + bedPreference +
    //            '&location=' + location +
    //            '&price=' + price +
    //            '&ratings=' + ratings;

    //        // Redirect to booking_process.aspx with the query string
    //        window.location.href = 'booking_process.aspx' + queryString;
    //    });
    //});

     
    </script>t>

 >
</body>
</html>
