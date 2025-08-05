<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Booking-process.aspx.vb" Inherits="Metacore_demo.Booking_process" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hotel Booking</title>
    <link rel="stylesheet" type="text/css" href="styles.css" />
    <script src="scripts.js"></script>
    <style>
        .booking-container {
    max-width: 400px;
    margin: 50px auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

label {
    display: block;
    margin-bottom: 5px;
}

input, select {
    width: 100%;
    padding: 8px;
    margin-bottom: 10px;
}

button {
    background-color: #4CAF50;
    color: white;
    padding: 10px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background-color: #45a049;
}

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="booking-container">
            <h2>Hotel Booking</h2>
            <div>
                <label for="fullName">Full Name:</label>
                <input type="text" id="fullName" />
            </div>
            <div>
                <label for="email">Email:</label>
                <input type="text" id="email" />
            </div>
            <div>
                <label for="checkInDate">Check-in Date:</label>
                <input type="date" id="checkInDate" />
            </div>
            <div>
                <label for="roomType">Room Type:</label>
                <select id="roomType">
                    <option value="single">Single Room</option>
                    <option value="double">Double Room</option>
                    <option value="suite">Suite</option>
                </select>
            </div>
            <button type="button" onclick="processBooking()">Book Now</button>
            <div id="bookingResult"></div>
        </div>
    </form>
    <script>
        function processBooking() {
            var fullName = document.getElementById("fullName").value;
            var email = document.getElementById("email").value;
            var checkInDate = document.getElementById("checkInDate").value;
            var roomType = document.getElementById("roomType").value;

            // Implement your booking processing logic here
            // For simplicity, we will just show a success message
            var bookingResult = document.getElementById("bookingResult");
            bookingResult.innerHTML = "Booking confirmed for " + fullName + ".<br>Check-in Date: " + checkInDate + "<br>Room Type: " + roomType;
        }

    </script>
</body>
</html>