<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="PaymentMethod.aspx.vb" Inherits="Metacore_demo.PaymentMethod" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payment Method</title>
  <style>
    body {
        font-family: Arial, sans-serif;
        text-align: center;
        margin: 0; /* Remove default margin */
        padding: 50px; /* Add padding for better alignment */
        background-image: url("https://images.pexels.com/photos/518244/pexels-photo-518244.jpeg?auto=compress&amp;cs=tinysrgb&amp;w=1260&amp;h=750&amp;dpr=1"); 
        background-size: cover;
    }

    #paymentForm {
        margin-top: 100%; /* Adjust margin-top for the form */
        max-width: 600px;
        margin: 0 auto;
        border: 1px solid #ccc;
        padding: 20px;
        border-radius: 5px;
        background-color: white; /* Add a semi-transparent background */
    }

    #paymentForm img {
        max-width: 100%;
        height: auto;
        margin-bottom: 20px;
    }

    .payment-options {
        display: flex;
        justify-content: space-around;
        margin-bottom: 20px;
    }

    .payment-options img {
        max-width: 80px;
        height: auto;
        cursor: pointer;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-group label {
        display: block;
        font-weight: bold;
        margin-bottom: 5px;
    }

    .form-group input {
        width: 100%;
        padding: 8px;
        box-sizing: border-box;
    }

    .form-group button {
        background-color: #4CAF50;
        color: white;
        padding: 10px 15px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }
</style>

</head>
<body>
    <form id="form1" runat="server">
        <div id="paymentForm">
            <div class="payment-options">
               <img src="https://logowik.com/content/uploads/images/219_visa.jpg" width="100" height="80" alt="Visa" onclick="selectPaymentMethod('Visa')" />

                <img src="https://logowik.com/content/uploads/images/paypal-new-20232814.logowik.com.webp"  width="100" height="100"alt="PayPal" onclick="selectPaymentMethod('PayPal')" />
                <img src="https://logowik.com/content/uploads/images/maya-payments996.logowik.com.webp" width="100" height="80" alt="Cash" onclick="selectPaymentMethod('Cash')" />
            </div>

            <div class="form-group">
                <label for="cardNumber">Card Number:</label>
                <input type="text" id="cardNumber" name="cardNumber" placeholder="Enter your card number" />
            </div>

            <div class="form-group">
                <label for="expiryDate">Expiry Date:</label>
                <input type="text" id="expiryDate" name="expiryDate" placeholder="MM/YYYY" />
            </div>

            <div class="form-group">
                <label for="cvv">CVV:</label>
                <input type="text" id="cvv" name="cvv" placeholder="Enter CVV" />
            </div>

            <div class="form-group">
             <a href="Admin_Dashboard.aspx" type="button" onclick="processPaymentAndAlert()" style="display: inline-block; padding: 10px 20px; font-size: 16px; text-align: center; text-decoration: none; background-color: #6064b6; color: #ffffff; border-radius: 5px; transition: background-color 0.3s ease;" onmouseover="this.style.backgroundColor='#4a4d99'" onmouseout="this.style.backgroundColor='#6064b6'">Make Payment</a>
            </div>
        </div>

        <script>
            function selectPaymentMethod(method) {
                // You can customize this function to handle the selected payment method
                alert('Selected Payment Method: ' + method);
            }

            function processPayment() {
                // Add your payment processing logic here
                // Example: Simulate different payment methods
                var selectedMethod = document.querySelector('.payment-options img.selected').alt;

                switch (selectedMethod) {
                    case 'Visa':
                        alert('Processing Visa payment...');
                        break;
                    case 'PayPal':
                        alert('Processing PayPal payment...');
                        break;
                    case 'Cash':
                        alert('Processing Cash payment...');
                        break;
                    default:
                        alert('Please select a payment method.');
                }
            }

            function processPaymentAndAlert() {
                // Add your payment processing logic here

                // Display success alert
                alert("Payment successful! Proceeding to dashboard.");

                // Redirect to the dashboard if needed
                // window.location.href = "Admin_Dashboard.aspx";
            }
        </script>
    </form>
</body>
</html>
