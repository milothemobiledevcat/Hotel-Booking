<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Contact-us.aspx.vb" Inherits="Metacore_demo.Contact_us" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hotel Booking</title>
    <link rel="stylesheet" type="text/css" href="styles.css" />
    <script src="scripts.js"></script>
    <style>
        .booking-container, .contact-container {
    max-width: 400px;
    margin: 20px;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
    float: left;
}

.contact-container {
    margin-left: 40px;
}

textarea {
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
            <!-- Booking Form -->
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

        <div class="contact-container">
            <h2>Contact Us</h2>
            <!-- Contact Form -->
            <div>
                <label for="contactName">Your Name:</label>
                <input type="text" id="contactName" />
            </div>
            <div>
                <label for="contactEmail">Your Email:</label>
                <input type="text" id="contactEmail" />
            </div>
            <div>
                <label for="message">Message:</label>
                <textarea id="message" rows="4"></textarea>
            </div>
            <button type="button" onclick="submitInquiry()">Submit Inquiry</button>
            <div id="inquiryResult"></div>
        </div>
    </form>
    <script>
        function submitInquiry() {
            var contactName = document.getElementById("contactName").value;
            var contactEmail = document.getElementById("contactEmail").value;
            var message = document.getElementById("message").value;

            // Implement your inquiry submission logic here
            // For simplicity, we will just show a success message
            var inquiryResult = document.getElementById("inquiryResult");
            inquiryResult.innerHTML = "Inquiry submitted successfully!<br>Thank you, " + contactName + "!";
        }

    </script>
</body>
</html>