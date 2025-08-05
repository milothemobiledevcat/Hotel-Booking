<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Loginpage.aspx.vb" Inherits="Metacore_demo.Loginpage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        body {
            margin: 0;
            padding: 0;
            display: flex;
            background-image: url("../Images/hots1.jpg"); 
            justify-content: center;
            background-size: cover;
            align-items: center;
            height: 100vh;
            font-family: 'Roboto', sans-serif; /* material design font */
        }

        #form-container {
            display: flex;
            width: 600px;
            height: 500px;
            margin-left: auto;
            margin-right: auto;
            background-color: white;
            opacity: 0.95;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /*  shadow */
            border-radius: 8px; /* rounded corners */
        }

        #image-container {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            background-color: #808080;
        }

        #login-container {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 20px; /* Added padding for better spacing */
        }

        #form1 {
            width: 100%;
        }

        #Image1 {
            max-width: 50%;
            max-height: 90%;
            border-radius: 50%;
        }

        #welcome-image {
            display: block;
            margin-left: auto;
            margin-right: auto;
            max-width: 200%;
            height: 70px;
            margin-top: 40px; /* Adjust margin as needed */
        }

        .login-input {
            margin-bottom: 10px;
            width: 80%;
            padding: 8px;
            border-radius: 4px;
            transition: border-color 0.3s ease;
            text-align: center; /* Center text within the labels */
        }

        .login-heading {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 20px;
            font-family: 'Gill Sans', 'Gill Sans MT', Calibri, 'Trebuchet MS', sans-serif;
            text-align: center; /* Center the login heading text */
        }

        .login-input:focus {
            border-color: #4cff00; /* Highlight the input field on focus */
        }

        .action-buttons {
            margin-top: 20px; /* Increased top margin for better spacing */
            display: flex;
            flex-direction: column;
        }

        .action-button {
            margin-bottom: 10px;
            height: 30px; /* Increase button height for better touch targets */
            width: 240px; /* Make buttons slightly wider */
            background-color: #1a1111; /* Material blue color */
            color: #fff; /* Text color */
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

            .action-button:hover {
                background-color: #1565c0; /* Darker blue on hover */
            }

        .btn {
            background-color: #1a1111; /* Materialistic blue color */
            color: white;
            padding: 10px 40px;
            border: none;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 16px;
            margin: 4px 2px;
            cursor: pointer;
            border-radius: 4px;
            transition: background-color 0.3s;
        }

            .btn:hover {
                background-color: #0e7ae1; /* Darker blue on hover */
            }

        .yourCustomFontSize {
            font-size: 8px;
            font-weight: bold;
            font-style: italic;
        }
        .login2-heading {
            font-size: 11px;
            font-weight: bold;
            margin-bottom: 20px;
            font-family: 'Gill Sans', 'Gill Sans MT', Calibri, 'Trebuchet MS', sans-serif;
            text-align: center; /* Center the login heading text */
        }
    </style>
</head>
<body>


    <form id="form1" runat="server">
        <div id="form-container">
            <div id="image-container">
                <asp:Image ID="Image1" runat="server" ImageUrl="../Images/login-circle.png" AlternateText="Image Description" />
                <!-- Placeholder div with an example image -->
                <div class="tagline">
                    <asp:Label ID="lblMessage" runat="server" Text="Where Comfort Meets Luxury, Your Home Away from Home." CssClass="yourCustomFontSize"></asp:Label>
                </div>

                <br />
                <br />
                <br />
                <br />
                <div class="action-buttons">
                    <asp:Button ID="btnregister" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Register account here" UseSubmitBehavior="False" />
                    <asp:Button ID="btnForgotPassword"  CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Forgot password?" UseSubmitBehavior="False" />
                    <asp:Button ID="btnRegisterHotel"  CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Register your hotel here" UseSubmitBehavior="False" />
                       <asp:Button ID="Btnhomepage"  CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Homepage" UseSubmitBehavior="False" />
                </div>
            </div>
            <div id="login-container">
                <!-- Welcome Image -->
                <img id="welcome-image" src="../Images/login-banner2.png" alt="Welcome Image" width="300px" />

                <!-- Login Form -->
                <div class="login-heading">Login your account here</div>
                  <div class="login2-heading">Please input your email address and password to log in</div>
                <label for="txtUsername" class="login-input">Emai Address:</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="login-input"></asp:TextBox>

                <label for="txtPassword" class="login-input">Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="login-input"></asp:TextBox>

               <asp:Button ID="btnLogin1" CssClass="btn" runat="server" Text="Login Account" OnClientClick="loginSuccess();" />

            </div>
        </div>

    </form>
     <script>
      
     </script>
</body>
</html>

