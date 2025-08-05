<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Rooms-Info.aspx.vb" Inherits="Metacore_demo.Rooms_Info" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Bootstrap JS and Popper.js -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.0.9/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <!-- Add any necessary style or script references here -->
    <style>
        /* Add your custom styles for the table here */
        table {
            border-collapse: collapse;
            width: 100%;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }

        .button-container {
            display: flex;
            gap: 5px;
        }

        .view-btn, .edit-btn, .delete-btn {
            padding: 5px 10px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            cursor: pointer;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>Room Information</h2>

    <div>
        <asp:GridView ID="roomInfo" runat="server" AutoGenerateColumns="false">
            <Columns>
                <asp:BoundField DataField="HotelID" HeaderText="Hotel" />
                <asp:BoundField DataField="HotelName" HeaderText="Hotel Name" />
                <asp:BoundField DataField="Location" HeaderText="Location" />
                <asp:TemplateField>
                    <ItemTemplate>
                        <asp:LinkButton ID="View" Text="View" runat="server" OnClick="View_Click"></asp:LinkButton>
                        <%--<asp:LinkButton ID="Edit" text="Edit" runat="server" OnClick="Edit_Click"></asp:LinkButton>
                            <asp:LinkButton ID="Delete" text="Delete" runat="server"  OnClick="Delete_Click"></asp:LinkButton>--%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <%--  <table class="table table-bordered">
        <thead>
            <tr>
                <th>Room ID</th>
                <th>Room Picture</th>
                <th>Room Name</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <!-- Replace the following with your actual data binding logic -->
            <tr>
                <td>1</td>
                <td>
                    <img src="room1.jpg" alt="Room 1" width="50" height="50"></td>
                <td>Deluxe Room</td>
                <td class="button-container">
                    <a href="#" class="view-btn">View</a>
                    <a href="#" class="edit-btn" data-toggle="modal" data-target="#editModal">Edit</a>
                    <a href="#" class="delete-btn">Delete</a>
                </td>
            </tr>
            <tr>
                <td>2</td>
                <td>
                    <img src="room2.jpg" alt="Room 2" width="50" height="50"></td>
                <td>Standard Room</td>
                <td class="button-container">
                    <a href="#" class="view-btn">View</a>
                    <a href="#" class="edit-btn" data-toggle="modal" data-target="#editModal">Edit</a>
                    <a href="#" class="delete-btn">Delete</a>
                </td>
            </tr>
        </tbody>
    </table>--%>
    <div class="modal" id="AddhotelModal">
        <div class="modal-dialog">
            <div class="modal-content">
                <!-- Modal Header -->
                <div class="modal-header">
                    <h4 class="modal-title">Edit Room Properties</h4>
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>

                <!-- Modal Body -->
                <div class="modal-body">

                    <div class="form-group">
                        <label for="FileUpload">Upload Hotel Image:</label>
                        <asp:FileUpload ID="upfileUpload" runat="server" CssClass="form-control" />
                    </div>

                    <!-- Hotel Name -->
                    <div class="form-group">
                        <label for="HotelName">Hotel Name:</label>
                        <asp:TextBox ID="txtHotelName" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label for="PropertyType">PropertyType:</label>
                        <asp:DropDownList ID="ddlPropertyType" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>


                    <!-- facilities -->
                    <div class="form-group">
                        <label for="facilities">facilities:</label>
                        <asp:DropDownList ID="ddlfacilities" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- Meals -->
                    <div class="form-group">
                        <label for="Meals">Meals:</label>
                        <asp:DropDownList ID="ddlMeals" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- room facilities -->
                    <div class="form-group">
                        <label for="Room facilities">Room facilities:</label>
                        <asp:DropDownList ID="ddlroomfacilities" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- bed preference -->
                    <div class="form-group">
                        <label for="bed preference">Bed Preference:</label>
                        <asp:DropDownList ID="ddlbedpreference" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- location -->
                    <div class="form-group">
                        <label for="Location">Location:</label>
                        <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- price -->
                    <div class="form-group">
                        <label for="Price">Price:</label>
                        <asp:DropDownList ID="ddlprice" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- ratings -->
                    <div class="form-group">
                        <label for="Ratings">Ratings:</label>
                        <asp:DropDownList ID="ddlratings" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- Modal Footer -->
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="btn btn-primary" />

                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
 <script>
     $(document).ready(function () {
     
         $(".view-btn").click(function () {
             // Show the modal
             $("#AddhotelModal").modal("show");

             return false;
         });
     });
 </script>

    <script>
        $(document).ready(function () {
            // Attach a click event handler to the Save button
            $("#<%= btnSave.ClientID %>").click(function () {
                // Check if any of the required dropdowns are not selected
                if ($("#<%= ddlPropertyType.ClientID %>").val() === "" ||
                    $("#<%= ddlfacilities.ClientID %>").val() === "" ||
                    $("#<%= ddlMeals.ClientID %>").val() === "" ||
                    $("#<%= ddlroomfacilities.ClientID %>").val() === "" ||
                    $("#<%= ddlbedpreference.ClientID %>").val() === "" ||
                    $("#<%= ddlLocation.ClientID %>").val() === "" ||
                    $("#<%= ddlprice.ClientID %>").val() === "" ||
                    $("#<%= ddlratings.ClientID %>").val() === "") {

                    // Display an alert or any other validation message
                    alert("Please fill out all the required fields before saving.");

                    // Prevent the default button click behavior
                    return false;
                }

                // If all required fields are filled, show success alert after saving
                else {
                    alert("Hotel data saved successfully.");
                }
            });
        });

    </script>
</asp:Content>
