<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Booking_Process.aspx.vb" Inherits="Metacore_demo.Booking_Process" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <title>Booking-Process</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />

    <style>
        @import url("https://fonts.googleapis.com/css2?family=Poppins:wght@100;200;300;400;500;600&display=swap");

        * {
            font-family: "Poppins", sans-serif;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: url();
            background-size: cover;
            background-position: center;
        }

        .wrapper {
            max-width: 700px;
            width: 100%;
            background: #fff;
            padding: 25px 30px;
            color: black;
            border-radius: 10px;
            box-shadow: 0 5px 10px rgba(0, 0, 0, 0.11);
            border: 5px solid #ccc; /* Add this line to add a border */
        }


            .wrapper .title {
                color: #fff;
                font-size: 25px;
                font-weight: 600;
                text-align: center;
                margin-bottom: 30px;
            }

        form .user-details {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            margin: 12px 0 12px 0;
        }

        .date-time .col,
        .user-details .input-box {
            margin-bottom: 15px;
            width: calc(100% / 2 - 20px);
            position: relative;
        }

        .input-box i {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            right: 15px;
            color: #aaa;
            pointer-events: none;
        }

        .date-time input,
        .input-box input {
            height: 45px;
            width: 100%;
            outline: none;
            font-size: 16px;
            border-radius: 5px;
            padding-left: 15px;
            border: 1px solid #ccc;
            border-bottom-width: 2px;
            transition: all 0.3s ease;
        }

        .date-time,
        .date-time .inputs {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

            .date-time span {
                color: #fff;
                font-weight: 500;
                margin-bottom: 10px;
                display: block;
            }

            .date-time input:nth-child(1) {
                width: 60%;
            }

            .date-time input:nth-child(2) {
                width: 40%;
                margin-left: 10px;
            }

        form .row {
            display: flex;
            align-items: center;
            justify-content: space-around;
            margin-top: 20px;
        }

        .row .box {
            width: 100%;
            height: 25px;
        }

        .box select {
            width: 100%;
            height: 100%;
            font-size: 16px;
            padding-left: 15px;
            outline: none;
        }

        .box:nth-child(1) select {
            border-radius: 5px 0 0 5px;
        }

        .box:nth-child(3) select {
            border-radius: 0 5px 5px 0;
        }

        form button {
            margin-top: 30px;
            height: 45px;
            width: 100%;
            background: #4070f4;
            border-radius: 5px;
            outline: none;
            border: none;
            font-size: 18px;
            font-weight: 500;
            color: #fff;
            cursor: pointer;
            letter-spacing: 1px;
            transition: all 0.3s ease;
        }

            form button:hover {
                opacity: 0.8;
            }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            font-size: 16px;
            font-weight: bold;
            text-align: center;
            text-decoration: none;
            cursor: pointer;
            border: 2px solid #3498db;
            border-radius: 5px;
            color: #Ffffff;
            background-color: #3498db;
            transition: background-color 0.3s ease;
        }

            .btn:hover {
                background-color: #2980b9;
            }

        .box {
            margin-bottom: 40px;
            width: 100%
        }

        .book-now-btn {
            width: 100%;
        }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            font-size: 16px;
            font-weight: bold;
            text-align: center;
            text-decoration: none;
            cursor: pointer;
            border: 2px solid #3498db;
            border-radius: 5px;
            color: #ffffff;
            background-color: #3498db;
            transition: background-color 0.3s ease;
            width: 100%; /* Set the width to 100% */
        }

            .btn:hover {
                background-color: #2980b9;
            }

        .scroll-container {
            max-height: 800px; /* Set your preferred max height */
            overflow-y: auto;
        }
    </style>

</head>

<body>
    <form runat="server">
        <div class="scroll-container">
            <div class="wrapper">
                <div class="title" style="color: black;">Please fill up the Form :</div>

                <div class="content">
                    <div class="user-details">
                        <div class="input-box">
                            <i class="fas fa-user"></i>
                            <asp:TextBox runat="server" ID="txtFirstName" placeholder="First Name"></asp:TextBox>
                        </div>
                        <div class="input-box">
                            <i class="fas fa-user"></i>
                            <asp:TextBox runat="server" ID="txtLastName" placeholder="Last Name"></asp:TextBox>
                        </div>
                        <div class="input-box">
                            <i class="fas fa-phone"></i>
                            <asp:TextBox runat="server" ID="txtPhoneNumber" placeholder="Phone Number"></asp:TextBox>
                        </div>
                        <div class="input-box">
                            <i class="fas fa-envelope"></i>
                            <asp:TextBox runat="server" ID="txtEmailAddress" placeholder="Email Address" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>
                    <div class="date-time">
                        <div class="col">
                            <span style="color: black;">Check-in</span>
                            <div class="inputs">
                                <asp:TextBox runat="server" ID="txtCheckInDate" TextMode="Date" Style="color: black;"></asp:TextBox>
                                <asp:TextBox runat="server" ID="txtCheckInTime" TextMode="Time" Style="color: black;"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col">
                            <span style="color: black;">Check-out</span>
                            <div class="inputs">
                                <asp:TextBox runat="server" ID="txtCheckOutDate" TextMode="Date" Style="color: black;"></asp:TextBox>
                                <asp:TextBox runat="server" ID="txtCheckOutTime" TextMode="Time" Style="color: black;"></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="box">
                            <center>
                                <label>Hotel Name</label></center>
                            <asp:TextBox ID="txtHotelName" Font-Size="Large" runat="server" Style="width: 315px; height: 45px; text-align: center;" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="box">
                            <center>
                                <label>Property Type</label></center>
                            <asp:TextBox ID="txtPropertyType" Font-Size="Large" runat="server" Style="width: 315px; height: 45px; text-align: center;" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <div class="box">
                            <center>
                                <label>Bed-Preference</label></center>
                            <asp:TextBox ID="txtBedPreference" Font-Size="Large" runat="server" Style="width: 315px; height: 45px; text-align: center;" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="box">
                            <center>
                                <label>Meals</label></center>
                            <asp:TextBox ID="txtMeals" Font-Size="Large" runat="server" Style="width: 315px; height: 45px; text-align: center;" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <div class="box">
                            <center>
                                <label>Room Facilities</label></center>
                            <asp:TextBox ID="txtRoomfacilities" Font-Size="Large" runat="server" Style="width: 315px; height: 45px; text-align: center;" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="box">
                            <center>
                                <label>Facilities</label></center>
                            <asp:TextBox ID="txtFacilities" Font-Size="Large" runat="server" Style="width: 315px; height: 45px; text-align: center;" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <div class="box">
                            <center>
                                <label>Location</label></center>
                            <asp:TextBox ID="txtLocation" Font-Size="Large" runat="server" Style="width: 315px; height: 45px; text-align: center;" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="box">
                            <center>
                                <label>Price</label></center>
                            <asp:TextBox ID="txtPrice" Font-Size="Large" runat="server" Style="width: 315px; height: 45px; text-align: center;" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <asp:Button runat="server" ID="btnBookNow" Text="Book Now" CssClass="btn" />
                    </div>
                </div>
            </div>
        </div>
    </form>

</body>
</html>

