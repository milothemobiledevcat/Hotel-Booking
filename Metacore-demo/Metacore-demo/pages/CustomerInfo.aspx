<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="CustomerInfo.aspx.vb" Inherits="Metacore_demo.CustomerInfo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Add your custom CSS styles here */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            border-right: none; /* Remove vertical border */
            padding: 8px;
            text-align: left;
        }

        th {
            background-color: #007bff; /* Blue background color */
            color: #fff; /* White text color */
        }

        tr:nth-child(even) {
            background-color: rgb(128 128 128 / 0.21);
        }

        tr:hover {
            background-color: #e0e0e0;
        }
    </style>
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script>
        $(document).ready(function () {
            // Search functionality
            $("#searchInput").on("keyup", function () {
                var value = $(this).val().toLowerCase();
                $("table tr").filter(function () {
                    $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
                });
            });

            // Filter functionality
            $(".filterSelect").on("change", function () {
                var filterValue = $(this).val();
                if (filterValue === "All") {
                    $("table tr").show();
                } else {
                    $("table tr").hide();
                    $("table tr:has(td:nth-child(" + (parseInt(filterValue) + 1) + "))").show();
                }
            });
        });
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div>
        <h2>Customer Information</h2>

        <!-- Search input -->
        <input type="text" id="searchInput" placeholder="Search...">

        <!-- Filter dropdown -->
        <label for="filterSelect">Filter by Room Type:</label>
        <select id="filterSelect" class="filterSelect">
            <option value="All">All</option>
            <option value="6">Suite Room</option>
            <option value="7">Standard Room</option>
            <option value="8">Deluxe Room</option>
        </select>
        <table>
            <tr>
                <th>Customer ID</th>
                <th>Name</th>
                <th>Contact Information</th>
                <th>Email</th>
                <th>Check-in Date</th>
                <th>Check-out Date</th>
                <th>Room Type</th>
                <th>Number of Guests</th>
            </tr>
            <tr>
                <td>1</td>
                <td>
                    <asp:Label ID="lblCustomerName1" runat="server" Text="Juan dela Cruz"></asp:Label></td>
                <td>
                    <asp:Label ID="lblContactInfo1" runat="server" Text="0912-345-6789"></asp:Label></td>
                <td>
                    <asp:Label ID="lblEmail1" runat="server" Text="juan.delacruz@example.com"></asp:Label></td>
                <td>
                    <asp:Label ID="lblCheckInDate1" runat="server" Text="2024-03-10"></asp:Label></td>
                <td>
                    <asp:Label ID="lblCheckOutDate1" runat="server" Text="2024-03-15"></asp:Label></td>
                <td>
                    <asp:Label ID="lblRoomType1" runat="server" Text="Suite Room"></asp:Label></td>
                <td>
                    <asp:Label ID="lblNumGuests1" runat="server" Text="3"></asp:Label></td>
            </tr>
            <tr>
                <td>2</td>
                <td>
                    <asp:Label ID="Label1" runat="server" Text="John Doe"></asp:Label></td>
                <td>
                    <asp:Label ID="Label2" runat="server" Text="0987-654-3210"></asp:Label></td>
                <td>
                    <asp:Label ID="Label3" runat="server" Text="john.doe@example.com"></asp:Label></td>
                <td>
                    <asp:Label ID="Label4" runat="server" Text="2024-03-11"></asp:Label></td>
                <td>
                    <asp:Label ID="Label5" runat="server" Text="2024-03-16"></asp:Label></td>
                <td>
                    <asp:Label ID="Label6" runat="server" Text="Standard Room"></asp:Label></td>
                <td>
                    <asp:Label ID="Label7" runat="server" Text="2"></asp:Label></td>
            </tr>
            <tr>
                <td>3</td>
                <td>
                    <asp:Label ID="Label8" runat="server" Text="Jane Smith"></asp:Label></td>
                <td>
                    <asp:Label ID="Label9" runat="server" Text="0123-456-7890"></asp:Label></td>
                <td>
                    <asp:Label ID="Label10" runat="server" Text="jane.smith@example.com"></asp:Label></td>
                <td>
                    <asp:Label ID="Label11" runat="server" Text="2024-03-12"></asp:Label></td>
                <td>
                    <asp:Label ID="Label12" runat="server" Text="2024-03-18"></asp:Label></td>
                <td>
                    <asp:Label ID="Label13" runat="server" Text="Deluxe Room"></asp:Label></td>
                <td>
                    <asp:Label ID="Label14" runat="server" Text="1"></asp:Label></td>
            </tr>
            <tr>
                <td>4</td>
                <td>
                    <asp:Label ID="Label15" runat="server" Text="Alice Johnson"></asp:Label></td>
                <td>
                    <asp:Label ID="Label16" runat="server" Text="0456-789-1230"></asp:Label></td>
                <td>
                    <asp:Label ID="Label17" runat="server" Text="alice.johnson@example.com"></asp:Label></td>
                <td>
                    <asp:Label ID="Label18" runat="server" Text="2024-03-14"></asp:Label></td>
                <td>
                    <asp:Label ID="Label19" runat="server" Text="2024-03-20"></asp:Label></td>
                <td>
                    <asp:Label ID="Label20" runat="server" Text="Executive Suite"></asp:Label></td>
                <td>
                    <asp:Label ID="Label21" runat="server" Text="4"></asp:Label></td>
            </tr>
            <!-- Your existing customer rows remain the same -->
        </table>
    </div>

</asp:Content>
