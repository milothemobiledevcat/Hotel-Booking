<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Customer_Dashboard.Master" CodeBehind="Customer_UserProfile.aspx.vb" Inherits="Metacore_demo.Customer_UserProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.10.5/dist/sweetalert2.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" integrity="sha384-B4gt1jrGC7Jh4AgTPSdUtOBvfO8sh+Wy6m5PbXz8FUuQpiAakH1Tvl8u+mnWlgM" crossorigin="anonymous">

    <style>
        .profile-image-container {
            position: relative;
            display: inline-block;
        }

        .profile-image-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.6); /* Adjust the overlay color and opacity */
            opacity: 0;
            transition: opacity 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

            .profile-image-overlay:hover {
                opacity: 1;
            }

            .profile-image-overlay p {
                color: #fff; /* Adjust the text color */
                text-align: center;
                font-size: 16px;
                font-weight: bold;
            }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="tab-content mt-3">
            <div class="d-flex align-items-center">
                <!-- General Tab -->
                <div class="ml-2 order-1">
                    <asp:Label ID="lblUserEmail" runat="server" class="mb-4 mr-5" Style="font-family: Courier New, Courier, monospace; font-size: 20px; font-weight: bold; text-align: center; color: #333; border-bottom: 2px solid #333; padding-bottom: 5px;"></asp:Label>

                </div>

                <div class="profile-container mb-4">
                    <div class="profile-image-container">
                        <img src="/Images/Customer_Profile.png" alt="Profile Image" height="130" width="140" class="profile-image" />
                        <div class="profile-image-overlay">
                            <p>Edit Photo</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="tab-pane fade show active" id="general" role="tabpanel" aria-labelledby="general-tab">
            <!-- General profile content goes here -->
            <div class="row mt-2">
                <div class="col-md-6">
                    <div class="mb-3">
                        <label for="firstName" class="form-label">First Name:</label>
                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>

                </div>
                <div class="col-md-6">
                    <div class="mb-3">
                        <label for="lastName" class="form-label">Last Name:</label>
                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="mb-3">
                        <label for="email" class="form-label">Email:</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="mb-3">
                        <label for="phoneNumber" class="form-label">Phone Number:</label>
                        <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="mb-3">
                        <label for="Baranggay" class="form-label">Baranggay:</label>
                        <asp:TextBox ID="txtBaranggay" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="mb-3">
                        <label for="streetAddress" class="form-label">Street Address:</label>
                        <asp:TextBox ID="txtStreetAddress" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="mb-3">
                        <label for="city" class="form-label">City:</label>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="mb-3">
                        <label for="zipCode" class="form-label">Zip Code:</label>
                        <asp:TextBox ID="txtZipCode" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>

                <div class="col-md-5 ">
                    <div class="mb-3 mr-5">
                        <asp:LinkButton ID="btnUpdateProfile" Text="Update Profile" runat="server" OnClientClick="showModal()" Style="background-color: #0275d8; color: white; padding: 5px 10px; text-align: center; text-decoration: none; display: inline-block; border-radius: 5px; margin-bottom: 10px; margin-left: 10px;" data-toggle="modal" data-target="#UpdateProfile" />
                    </div>
                </div>
            </div>

            <div class="modal" id="UpdateProfile">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <!-- Modal Header -->
                        <div class="modal-header">
                            <h4 class="modal-title">Update Profile Information</h4>
                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                        </div>
                        </
                            <!-- Modal Body -->
                        <div class="modal-body">

                            <!-- Hotel Name -->
                            <div class="form-group">
                                <label for="Firstname">Firstname:</label>
                                <asp:TextBox ID="txtUpdateFirstname" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <label for="Lastname">Lastname:</label>
                                <asp:TextBox ID="txtUpdateLastname" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>


                            <!-- facilities -->
                            <div class="form-group">
                                <label for="Email">Email:</label>
                                <asp:TextBox ID="txtUpdateEmail" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <!-- Meals -->
                            <div class="form-group">
                                <label for="PhoneNumber">Phone Number:</label>
                                <asp:TextBox ID="txtUpdatePhoneNumber" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <!-- room facilities -->
                            <div class="form-group">
                                <label for="Barangay">Baranggay:</label>
                                <asp:TextBox ID="txtUpdateBaranggay" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <!-- bed preference -->
                            <div class="form-group">
                                <label for="StreetAdd">Street Address:</label>
                                <asp:TextBox ID="txtUpdateStreetAddress" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <!-- location -->
                            <div class="form-group">
                                <label for="City">City:</label>
                                <asp:TextBox ID="txtUpdatelocation" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <label for="zip">Zip Code:</label>
                                <asp:TextBox ID="txtUpdateZipCode" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <!-- Modal Footer -->
                            <div class="modal-footer">
                                <asp:LinkButton ID="btnSaveProfile" runat="server" Text="Update" CssClass="btn btn-primary" OnClick="btnProfile_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.10.5/dist/sweetalert2.all.min.js"></script>

            <!-- Bootstrap CSS -->
            <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">

            <!-- jQuery -->
            <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"></script>

            <!-- Popper.js -->
            <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js"></script>

            <!-- Bootstrap JS -->
            <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
</asp:Content>
