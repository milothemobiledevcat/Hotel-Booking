<%@ Page Title="" Language="vb" AutoEventWireup="True" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Rooms-Info.aspx.vb" Inherits="Metacore_demo.Rooms_Info" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <!-- SweetAlert CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.15.0/font/bootstrap-icons.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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

    <div style="float: right; margin-top: 20px;">
        <asp:LinkButton ID="btnAddHotel" runat="server" OnClick="AddHotel_Click" Style="background-color: #28a745; color: white; padding: 5px 10px; text-align: center; text-decoration: none; display: inline-block; border-radius: 5px; margin-bottom: 10px;">
    <i class="fas fa-plus"></i> Add Rooms
        </asp:LinkButton>

    </div>

    <div style="float: right; margin-right: 10px; margin-top: 25px;">
        <asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
            <asp:ListItem Text="Active" Value="Active" />
            <asp:ListItem Text="Inactive" Value="Inactive" />
        </asp:DropDownList>
    </div>



    <asp:GridView ID="gvroomInfo" runat="server" AutoGenerateColumns="false">
        <Columns>
            <asp:BoundField DataField="HotelID" HeaderText="Room" />
            <asp:BoundField DataField="HotelName" HeaderText="Room Name" />
            <asp:BoundField DataField="Location" HeaderText="Location" />
            <asp:BoundField DataField="Availability" HeaderText="Availability" />
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:LinkButton ID="View" runat="server" OnClick="View_Click" Style="background-color: #4CAF50; color: white; padding: 5px 10px; text-align: center; text-decoration: none; display: inline-block; border-radius: 5px;"><i class="fas fa-eye"></i> View</asp:LinkButton>
                    <asp:LinkButton ID="Update" runat="server" OnClick="View_Update" Style="background-color: #007BFF; color: white; padding: 5px 10px; text-align: center; text-decoration: none; display: inline-block; border-radius: 5px;"><i class="fas fa-edit"></i> Update</asp:LinkButton>
                    <asp:LinkButton ID="Delete" runat="server" OnClick="View_Delete" Style="background-color: #DC3545; color: white; padding: 5px 10px; text-align: center; text-decoration: none; display: inline-block; border-radius: 5px;"><i class="fas fa-trash-alt"></i> Delete</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>


    <div class="modal" id="AddhotelModal">
        <div class="modal-dialog">
            <div class="modal-content">
                <!-- Modal Header -->
                <div class="modal-header">
                    <h4 class="modal-title">Add Room Properties</h4>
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

    <div class="modal" id="UpdateHotelModal">
        <div class="modal-dialog">
            <div class="modal-content">
                <!-- Modal Header -->
                <div class="modal-header">
                    <h4 class="modal-title">Update Room Properties</h4>
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>

                <!-- Modal Body -->
                <div class="modal-body">

                    <div class="form-group">
                        <label for="Status">Status:</label>
                        <asp:DropDownList ID="ddlUpdateStatus" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- Hotel Name -->
                    <div class="form-group">
                        <label for="HotelName">Hotel Name:</label>
                        <asp:TextBox ID="txtUpdateHotelname" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label for="PropertyType">PropertyType:</label>
                        <asp:DropDownList ID="ddlUpdatePropertyType" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>


                    <!-- facilities -->
                    <div class="form-group">
                        <label for="facilities">facilities:</label>
                        <asp:DropDownList ID="ddlUpdatefacilities" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- Meals -->
                    <div class="form-group">
                        <label for="Meals">Meals:</label>
                        <asp:DropDownList ID="ddlUpdateMeals" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- room facilities -->
                    <div class="form-group">
                        <label for="Room facilities">Room facilities:</label>
                        <asp:DropDownList ID="ddlUpdateRoomFacilities" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- bed preference -->
                    <div class="form-group">
                        <label for="bed preference">Bed Preference:</label>
                        <asp:DropDownList ID="ddlUpdateBedPreference" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- location -->
                    <div class="form-group">
                        <label for="Location">Location:</label>
                        <asp:DropDownList ID="ddlUpdatelocation" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- price -->
                    <div class="form-group">
                        <label for="Price">Price:</label>
                        <asp:DropDownList ID="ddlUpdatePrice" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- ratings -->
                    <div class="form-group">
                        <label for="Ratings">Ratings:</label>
                        <asp:DropDownList ID="ddlUpdateRatings" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- Modal Footer -->
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <asp:Button ID="Updatehotel" runat="server" Text="Update" CssClass="btn btn-primary" OnClick="Updatehotel_Click" />


                    </div>
                </div>
            </div>


        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.0.9/dist/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <!-- Add any necessary style or script references here -->
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@10"></script>

    <script>

</script>


    <script>
        function confirmDelete() {
            Swal.fire({
                title: 'Are you sure?',
                text: 'You are about to delete the database. This action cannot be undone!',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes, delete it!'
            }).then((result) => {
                if (result.isConfirmed) {
                    // User clicked "Yes, delete it!" - Execute the deletion
                    deleteDatabase();
                }
            });
        }

        function deleteDatabase() {
            setTimeout(() => {
                Swal.fire({
                    title: 'Deleted!',
                    text: 'The database has been deleted successfully.',
                    icon: 'success'
                }).then(() => {

                });
            }, 1000); // Replace 1000 with the time it takes for your deletion operation
        }

        function reloadPage() {
            // Reload the page
            bindgridview();
        }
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
                function updateHotel() {
                    var hotelID = // Retrieve HotelID from the selected row or any other relevant method
                        var updatedHotelName = document.getElementById('txtUpdateHotelname').value;
                    var updatedPropertyType = document.getElementById('ddlUpdatePropertyType').value;
                    var updatedFacilities = document.getElementById('ddlUpdatefacilities').value;
                    var updatedMeals = document.getElementById('ddlUpdateMeals').value;
                    var updatedRoomFacilities = document.getElementById('ddlUpdateRoomFacilities').value;
                    var updatedBedPreference = document.getElementById('ddlUpdateBedPreference').value;
                    var updatedLocation = document.getElementById('ddlUpdatelocation').value;
                    var updatedPrice = document.getElementById('ddlUpdatePrice').value;
                    var updatedRatings = document.getElementById('ddlUpdateRatings').value;

                    // Create a data object with the updated values
                    var data = {
                        HotelID: hotelID,
                        HotelName: updatedHotelName,
                        PropertyType: updatedPropertyType,
                        Facilities: updatedFacilities,
                        Meals: updatedMeals,
                        RoomFacilities: updatedRoomFacilities,
                        BedPreference: updatedBedPreference,
                        Location: updatedLocation,
                        Price: updatedPrice,
                        Ratings: updatedRatings
                    };

                    // Use AJAX to send the data to the server
                    $.ajax({
                        type: 'POST',
                        url: 'Rooms-Info.aspx', // Replace with the actual URL of your web service
                        contentType: 'application/json; charset=utf-8',
                        data: JSON.stringify(data),
                        dataType: 'json',
                        success: function (response) {
                            if (response.d > 0) {
                                // Display a success message or perform any other post-update actions
                                alert('Update successful.');
                            } else {
                                // Display a message if no rows were affected (possibly the record with the specified HotelID was not found)
                                alert('Update failed. No matching record found.');
                            }
                        },
                        error: function (error) {
                            // Handle AJAX error
                            alert('Error: ' + error.responseText);
                        }
                    });
                }
            }

    </script>
</asp:Content>
