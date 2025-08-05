<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Hotel-register.aspx.vb" Inherits="Metacore_demo.Hotel_register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css" />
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
    width: 950px;
    height: 500px;
    margin-left: auto;
    margin-right: auto;
    background-color: white;
    opacity: 0.95;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1), 0 0 10px rgba(17, 20, 17, 0.2); /* shadow with glow effect */
    border-radius: 8px; /* rounded corners */
}




        #image-container {
            width: 30%;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            background-color: #808080;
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

        registration-form {
            display: flex;
            flex-direction: row; /* Arrange items horizontally */
            justify-content: space-between; /* Add space between input fields */
            align-items: center; /* Center items vertically */
        }



        .registration-input {
            margin-bottom: 4px;
            margin-left: 22px; /* Adjust left margin as needed */
            width: 42%; /* Adjust width based on your layout */
            padding: 8px;
            border: 2px solid #bdbdbd;
            border-radius: 4px;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
            text-align: center;
        }



            /* Add a box shadow for a subtle lift effect on hover */
            .registration-input:hover {
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }

            /* Style the focus state for better user feedback */
            .registration-input:focus {
                border-color: #2196F3;
                outline: none;
            }

        .Signup-heading {
            font-size: 55px;
            font-weight: bold;
            margin-bottom: 0px;
            font-family: 'Gill Sans', 'Gill Sans MT', Calibri, 'Trebuchet MS', sans-serif;
            text-align: center; /* Center the login heading text */
        }

        .p1-heading {
            font-size: 10px;
            font-weight: bold;
            margin-bottom: 0px;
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
            padding: 10px 70px;
            border: none;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 16px;
            margin: 4px 200px;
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
                    <asp:Button ID="btnLogin" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Login your account here" />
                    <asp:Button ID="btnForgotPassword" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Forgot password?" />
                    <asp:Button ID="btnRegisterHotel" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Register your hotel here" />
                    <asp:Button ID="Btnhomepage" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Homepage" />
                </div>
            </div>

            <div id="login-container">
                <!-- Welcome Image -->

                <br />
                <br />
                <br />
                <div class="Signup-heading">Hotel Register</div>
                <br />
                <div class="p1-heading">Please fill up the form to create an account</div>

                <br />
                <!-- New horizontal registration form elements -->
                <div class="horizontal-layout">
                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="registration-input" placeholder="Hotel Name"></asp:TextBox>
                    <asp:TextBox ID="txtLastName" runat="server" CssClass="registration-input" placeholder="Hotel Address"></asp:TextBox>
                </div>

                <div class="horizontal-layout">
                    <asp:TextBox ID="txtDOB" runat="server" CssClass="registration-input" placeholder="Website"></asp:TextBox>
                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="registration-input">
                        <asp:ListItem Text="Number of Rooms" Value="Male"></asp:ListItem>
                        <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <asp:TextBox ID="txtEmailAddress" runat="server" CssClass="registration-input" placeholder="Email Address"></asp:TextBox>

                <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="registration-input" placeholder="Phone Number"></asp:TextBox>

                <!-- New horizontal registration form elements for address -->
                <div>
                    <div class="horizontal-layout">
                        <asp:TextBox ID="txtStreetAddress" runat="server" CssClass="registration-input" placeholder="Website"></asp:TextBox>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="registration-input" placeholder="City"></asp:TextBox>
                    </div>

                    <div class="horizontal-layout">
                        <asp:TextBox ID="txtState" runat="server" CssClass="registration-input" placeholder="State/Province"></asp:TextBox>
                        <asp:TextBox ID="txtZIP" runat="server" CssClass="registration-input" placeholder="ZIP Code/Postal Code"></asp:TextBox>
                    </div>

                    <div class="horizontal-layout">
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="registration-input" placeholder="Password"></asp:TextBox>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="registration-input" placeholder="Confirm Password"></asp:TextBox>
                    </div>
                    <br />
                    <asp:Button ID="Button1" CssClass="btn" runat="server" Text="Register Account" />
                </div>
            </div>

        </div>
    </form>
    <script>
        $(document).ready(function () {
            // Assuming that txtDOB is the ClientID of your TextBox
            $('#<%= txtDOB.ClientID %>').datepicker();
        });
    </script>
</body>
</html>
