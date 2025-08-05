<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Customer_Dashboard.Master" CodeBehind="Customer_ChangePassword.aspx.vb" Inherits="Metacore_demo.Customer_ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.10.5/dist/sweetalert2.min.css" rel="stylesheet">
    <style>
        .container {
            margin-top: 50px;
            padding-top: 20px;
        }

        .card-body {
            position: relative;
        }

            .card-body img {
                position: absolute;
                top: -55%;
                left: 50%;
                transform: translateX(-50%);
                z-index: 1;
                transition: transform 0.3s ease-in-out; /* Smooth transition for the image */
            }

                .card-body img:hover {
                    animation: shake 0.5s ease-in-out; /* Apply the shake animation on hover */
                }

        @keyframes shake {
            0%, 100% {
                transform: translateX(-50%);
            }

            10%, 30%, 50%, 70%, 90% {
                transform: translateX(-50%) rotate(-5deg);
            }

            20%, 40%, 60%, 80% {
                transform: translateX(-50%) rotate(5deg);
            }
        }

        .card {
            background-color: rgba(255, 255, 255, 0.8);
        }

        .form-control {
            border: 2px solid #ced4da;
            transition: border-color 0.3s ease-in-out;
        }

            .form-control:focus {
                border-color: #4da6ff;
                box-shadow: 0 0 10px rgba(77, 166, 255, 0.5);
            }
            #successModal .modal-content {
     
        color: #000000; /* Text color */
    }

    #successModal .modal-header {
        color: #fff; /* Text color */
    }

    #successModal .modal-footer {
        background-color: #fff; /* Darker blue color for the footer */
        color: #fff; /* Text color */
    }
     
    </style>

    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <!-- Left Side - Image -->


            <!-- Right Side - Form -->
            <div class="container">
                <div class="row justify-content-center align-items-center">
                    <div class="col-md-6">
                        <div class="card">
                            <!-- Use a div for the card header with a background image -->
                            <div class="card-header with-image">
                                Create a new Password
                            </div>
                            <div class="card-body text-center">
                                <img src="../Images/Customer_ResetPass.png" class="img-fluid mx-auto d-block" width="140" height="280" alt="Enlarged Image">
                                <asp:TextBox ID="txtOldPassword" runat="server" CssClass="form-control mb-3" TextMode="Password" placeholder="Old Password"></asp:TextBox>
                                <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control mb-3" TextMode="Password" placeholder="New Password"></asp:TextBox>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control mb-3" TextMode="Password" placeholder="Confirm Password"></asp:TextBox>
                                <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" CssClass="btn btn-primary btn-block" />

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>


    <!-- Include Bootstrap JS and Popper.js -->
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
              <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.10.5/dist/sweetalert2.all.min.js"></script>
 
   
</asp:Content>
