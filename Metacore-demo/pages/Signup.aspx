<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Signup.aspx.vb" Inherits="Metacore_demo.Signup" %>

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
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* shadow */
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
            border: 1px solid #bdbdbd;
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

        BtnSignup {
            padding-bottom: 30px;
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
                    <asp:Button ID="btnLogin" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Login your account here" UseSubmitBehavior="False" />
                    <asp:Button ID="btnForgotPassword" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Forgot password?" UseSubmitBehavior="False" />
                    <asp:Button ID="btnRegisterHotel" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Register your hotel here" UseSubmitBehavior="False" />
                    <asp:Button ID="Btnhomepage" CssClass="action-button" Height="30px" Width="240px" runat="server" Text="Homepage" UseSubmitBehavior="False" />
                </div>
            </div>

            <div id="login-container">
                <!-- Welcome Image -->

                <br />
                <br />
                <br />
                <div class="Signup-heading">Register Here</div>
                <br />
                <div class="p1-heading">Please fill up the form to create an account</div>

                <br />
                <!-- New horizontal registration form elements -->
                <div class="horizontal-layout">
                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="registration-input" placeholder="First Name"></asp:TextBox>
                    <asp:TextBox ID="txtLastName" runat="server" CssClass="registration-input" placeholder="Last Name"></asp:TextBox>
                </div>

                <div class="horizontal-layout">
                    <asp:TextBox ID="txtDOB" runat="server" CssClass="registration-input" placeholder="Birthday"></asp:TextBox>
                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="registration-input" Height="35px" Width="298px">
                        <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                        <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <asp:TextBox ID="txtEmailAddress" runat="server" CssClass="registration-input" placeholder="Email Address"></asp:TextBox>

                <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="registration-input" placeholder="Phone Number"></asp:TextBox>

                <!-- New horizontal registration form elements for address -->
                <div>
                    <div class="horizontal-layout">
                        <asp:DropDownList ID="ddlRegion" runat="server" CssClass="registration-input" placeholder="ZIP Code/Postal Code" Height="35px" Width="298px" AutoPostBack="True"></asp:DropDownList>
                        <asp:DropDownList ID="ddlProvince" runat="server" CssClass="registration-input" Width="298px" AutoPostBack="True"></asp:DropDownList>
                    </div>

                    <div class="horizontal-layout">
                        <asp:DropDownList ID="ddlCity" runat="server" CssClass="registration-input" placeholder="City" AutoPostBack="True" Height="35px" Width="298px"></asp:DropDownList>
                        <asp:DropDownList ID="ddlBarangay" runat="server" CssClass="registration-input" placeholder="Barangay" Height="35px" Width="298px" AutoPostBack="True"></asp:DropDownList>
                    </div>
                    <div class="horizontal-layout">
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="registration-input" placeholder="Address"></asp:TextBox>
                        <asp:TextBox ID="txtZIP" runat="server" CssClass="registration-input" placeholder="ZIP Code/Postal Code"></asp:TextBox>
                    </div>

                    <div class="horizontal-layout">
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="registration-input" placeholder="Password"></asp:TextBox>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="registration-input" placeholder="Confirm Password"></asp:TextBox>
                    </div>



                    <br />
                    <asp:Button ID="BtnSignup" CssClass="btn" runat="server" Text="Register Account" />
                </div>
            </div>
        </div>
    </form>
    <script>
        $(document).ready(function () {
            $('#<%= txtDOB.ClientID %>').datepicker();

           $('#BtnSignup').click(function () {
               // Check if all categories are filled out
               if (!validateForm()) {
                   alert('Please fill out all categories before registering.');
                   return false; // Prevent form submission
               }

               // Check password alphanumeric combination
               if (!validatePassword()) {
                   alert('Password must be 8 characters and alphanumeric.');
                   return false; // Prevent form submission
               }

               // Check password match
               if (!validatePasswordMatch()) {
                   alert('Passwords do not match.');
                   return false; // Prevent form submission
               }

               // Check email format
               if (!validateEmail()) {
                   alert('Please enter a valid email address.');
                   return false; // Prevent form submission
               }

               // If all checks pass, you can proceed with form submission
           });

           function validateForm() {
               // Add or remove categories as needed
               var categories = [
                '<%= txtFirstName.ClientID %>',
                '<%= txtLastName.ClientID %>',
                '<%= txtDOB.ClientID %>',
                '<%= ddlGender.ClientID %>',
                '<%= txtEmailAddress.ClientID %>',
                '<%= txtPhoneNumber.ClientID %>',
                '<%= ddlProvince.ClientID %>',
                '<%= ddlCity.ClientID %>',
                '<%= ddlBarangay.ClientID %>',
                '<%= txtZIP.ClientID %>',
                '<%= txtPassword.ClientID %>',
                '<%= txtConfirmPassword.ClientID %>'
               ];

               for (var i = 0; i < categories.length; i++) {
                   var element = $('#' + categories[i]);
                   if (element.val() === '') {
                       return false;
                   }
               }

               return true;
           }

           function validatePassword() {
               var password = $('#<%= txtPassword.ClientID %>').val();
               // Add your alphanumeric validation logic here
               // For example, you can use a regular expression
               var alphanumericRegex = /^(?=.*[0-9])(?=.*[a-zA-Z])([a-zA-Z0-9]+)$/;

               return alphanumericRegex.test(password);
           }

           function validatePasswordMatch() {
               var password = $('#<%= txtPassword.ClientID %>').val();
            var confirmPassword = $('#<%= txtConfirmPassword.ClientID %>').val();

               return password === confirmPassword;
           }

           function validateEmail() {
               var email = $('#<%= txtEmailAddress.ClientID %>').val();
               // Use a regular expression to check if the email format is valid
               var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

               return emailRegex.test(email);
           }
       });
    </script>

</body>
</html>
