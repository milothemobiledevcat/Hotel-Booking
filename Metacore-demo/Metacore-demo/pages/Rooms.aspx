<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Rooms.aspx.vb" Inherits="Metacore_demo.Rooms" %>

<!DOCTYPE html>

<html>

<head>
    <title>Harborlights - Free Bootstrap 4 Template by Colorlib</title>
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


        .custom-card {
            height: 500px; /* Set the desired height for your cards */
        }

            .custom-card img {
                max-height: 100%; /* Make sure the image doesn't exceed the card height */
                width: 100%; /* Make the image take the full width of the card */
                object-fit: cover; /* Maintain aspect ratio and cover the entire card */
            }
    </style>

</head>
<body>



    <nav class="navbar navbar-expand-lg navbar-dark ftco_navbar bg-dark ftco-navbar-light" id="ftco-navbar">
        <div class="container">
            <a class="navbar-brand" href="index.html">Harbor<span>lights</span></a>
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
                    <span class="subheading">Harbor Lights Rooms</span>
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
                    <div class="col-md-2">
                        <label>Advance Filters</label>
                        <div class="form-group">
                            <div class="checkbox-group">
                                <label for="bed-preference">Bed-preference:</label>
                                <br>
                                <label>
                                    <input type="checkbox" name="bed-preference" value="twin">
                                    Twin
                                </label>
                                <br>
                                <label>
                                    <input type="checkbox" name="bed-preference" value="double">
                                    Double
                                </label>
                                <br>
                                <label>
                                    <input type="checkbox" name="bed-preference" value="king">
                                    King
                                </label>
                                <br>
                                <label>
                                    <input type="checkbox" name="bed-preference" value="queen">
                                    Queen
                                </label>
                                <br>
                            </div>
                        </div>
                        <div class="form-group">

                            <label for="propertyType">Property Type:</label>
                            <br />
                            <div class="checkbox-group">
                                <input type="checkbox" name="propertyType" value="Apartments">
                                Apartments<br>
                                <input type="checkbox" name="propertyType" value="Hotels">
                                Hotels<br>
                                <input type="checkbox" name="propertyType" value="Bed and Breakfast">
                                Bed and Breakfast<br>
                                <input type="checkbox" name="propertyType" value="Villas">
                                Villas<br>
                                <input type="checkbox" name="propertyType" value="Guest House">
                                Guest House
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="propertyType">Facilities:</label>
                            <br />
                            <div class="checkbox-group">
                                <label>
                                    <input type="checkbox" name="facilities" value="parking">
                                    Parking</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="free-wifi">
                                    Free Wifi</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="swimming-pool">
                                    Swimming Pool</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="non-smoking-rooms">
                                    Non-Smoking Rooms</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="family-rooms">
                                    Family Rooms</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="24-hour-front-desk">
                                    24-Hour Front Desk</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="restaurant">
                                    Restaurant</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="pets-allowed">
                                    Pets Allowed</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="facilities-for-disabled-guests">
                                    Facilities for Disabled Guests</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="room-service">
                                    Room Service</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="airport-shuttle">
                                    Airport Shuttle</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="spa-and-wellness-center">
                                    Spa and Wellness Center</label>
                                <br />
                                <label>
                                    <input type="checkbox" name="facilities" value="fitness-center">
                                    Fitness Center</label><br />
                                <label>
                                    <input type="checkbox" name="facilities" value="electric-vehicle-charging-station">
                                    Electric Vehicle Charging Station</label><br />
                            </div>

                        </div>
                        <div class="form-group">
                            <label for="meals">Meals:</label>
                            <div class="checkbox-group">
                                <label>
                                    <input type="checkbox" name="meals" value="self-catering">
                                    Self-Catering
                                </label>
                                <br>
                                <label>
                                    <input type="checkbox" name="meals" value="breakfast-included">
                                    Breakfast-Included
                                </label>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="Room-facilities">Room-facilities:</label>
                            <br />
                            <div class="checkbox-group">
                                <label>
                                    <input type="checkbox" name="Room-facilities" value="private-bathroom">
                                    Private Bathroom</label><br />
                                <label>
                                    <input type="checkbox" name="Room-facilities" value="air-conditioning">
                                    Air Conditioning</label><br />
                                <label>
                                    <input type="checkbox" name="Room-facilities" value="sea-view">
                                    Sea View</label><br />
                                <label>
                                    <input type="checkbox" name="Room-facilities" value="kitchen">
                                    Kitchen</label><br />
                                <label>
                                    <input type="checkbox" name="Room-facilities" value="balcony">
                                    Balcony</label><br />
                                <label>
                                    <input type="checkbox" name="Room-facilities" value="private-pool">
                                    Private Pool</label><br />
                                <label>
                                    <input type="checkbox" name="Room-facilities" value="hot-tub">
                                    Hot Tub</label><br />
                                <label>
                                    <input type="checkbox" name="Room-facilities" value="TV">
                                    TV</label><br />
                            </div>

                        </div>

                    </div>
                    <div class="col-md-10">
                        <div class="row">
                            <asp:Repeater ID="hotelRepeater" runat="server">
                                <ItemTemplate>

                                    <div class="col-md-4 mb-4">
                                        <div class="card custom-card">
                                            <img src='data:image/png;base64,<%# Convert.ToBase64String(Eval("ImagePath")) %>' alt="Hotel Image" />
                                            <div class="card-body">
                                                <p1 class="card-title">Hotel Name: <%# Eval("HotelName") %></p1>
                                                <p class="card-text">Property Type: <%# Eval("PropertyType") %></p>
                                                <p class="card-text">Facilities: <%# Eval("Facilities") %></p>
                                                <p class="card-text">Meals: <%# Eval("Meals") %></p>
                                                <p class="card-text">Room Facilities: <%# Eval("RoomFacilities") %></p>
                                                <p class="card-text">Bed Preference: <%# Eval("BedPreference") %></p>
                                                <p class="card-text">Location: <%# Eval("Location") %></p>
                                                <p class="card-text">Price: <%# Eval("Price") %></p>
                                                <p class="card-text">Ratings: <%# Eval("Ratings") %></p>
                                                <a href="#" class="btn btn-primary">Inquire Now</a>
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

    <%--    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
    <script src="../Assets2/js/jquery.min.js"></script>
    <script src="../Assets2/js/jquery-migrate-3.0.1.min.js"></script>
    <script src="../Assets2/js/popper.min.js"></script>
    <script src="../Assets2/js/bootstrap.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>--%>

    <script>

        // Attach event listeners to checkboxes
        $("input[type='checkbox']").on("change", function () {
            filterHotels();
        });

        function img_pathUrl(input) {
            // Assuming that the input.files[0] contains the selected file
            var imagePath = (window.URL ? URL : webkitURL).createObjectURL(input.files[0]);

            // Set the src attribute of the first img element on the page
            $("img:first").attr('src', imagePath || 'path/to/placeholder-image.jpg');
        }


        function filterHotels() {
            //pangfilter ng hotel ayon sa napili
            var selectedBedPreferences = getSelectedCheckboxes("bed-preference");
            var selectedPropertyTypes = getSelectedCheckboxes("propertyType");
            var selectedFacilities = getSelectedCheckboxes("facilities");
            var selectedMeals = getSelectedCheckboxes("meals");
            var selectedRoomFacilities = getSelectedCheckboxes("Room-facilities");


            $(".card").hide();
            //pangfilter ng hotel ayon sa napili

            $(".card").each(function () {
                var card = $(this);

                if (
                    matchesFilter(bedPreference, selectedBedPreferences) &&
                    matchesFilter(propertyType, selectedPropertyTypes) &&
                    matchesFilter(facilities, selectedFacilities) &&
                    matchesFilter(meals, selectedMeals) &&
                    matchesFilter(roomFacilities, selectedRoomFacilities)
                ) {
                    card.show();
                }
            });
        }

        function getSelectedCheckboxes(checkboxName) {
            var selectedCheckboxes = [];
            $("input[name='" + checkboxName + "']:checked").each(function () {
                selectedCheckboxes.push($(this).val());
            });
            return selectedCheckboxes;
        }

        // Helper function to check if a value matches the selected filters
        function matchesFilter(value, selectedFilters) {
            // If no filters are selected, return true
            if (selectedFilters.length === 0) {
                return true;
            }

            // Check if the value matches any of the selected filters
            for (var i = 0; i < selectedFilters.length; i++) {
                if (value.toLowerCase().includes(selectedFilters[i].toLowerCase())) {
                    return true;
                }
            }

            return false;
        }



    // Initially filter hotels based on default checkboxes
        /*    filterHotels();*/

    </script>

    <script>

</script>


</body>
</html>
