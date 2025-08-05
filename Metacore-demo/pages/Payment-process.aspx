<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Payment-process.aspx.vb" Inherits="Metacore_demo.Payment_process" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Payment Process</title>
    <link rel="stylesheet" type="text/css" href="styles.css" />
    <script src="scripts.js"></script>
    <style>
        .payment-container {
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

        input {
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
        <div class="payment-container">
            <h2>Payment Details</h2>
            <div>
                <label for="cardNumber">Card Number:</label>
                <input type="text" id="cardNumber" />
            </div>
            <div>
                <label for="expiryDate">Expiry Date:</label>
                <input type="text" id="expiryDate" placeholder="MM/YYYY" />
            </div>
            <div>
                <label for="cvv">CVV:</label>
                <input type="text" id="cvv" />
            </div>
            <button type="button" onclick="processPayment()">Process Payment</button>
            <div id="paymentResult"></div>
        </div>
    </form>
    <script>
        function processPayment() {
            var cardNumber = document.getElementById("cardNumber").value;
            var expiryDate = document.getElementById("expiryDate").value;
            var cvv = document.getElementById("cvv").value;

            // Implement your payment processing logic here
            // For simplicity, we will just show a success message
            var paymentResult = document.getElementById("paymentResult");
            paymentResult.innerHTML = "Payment processed successfully!";
        }
    </script>
</body>
</html>
