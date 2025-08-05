<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Admin_CustomerInfo.aspx.vb" Inherits="Metacore_demo.CustomerInfo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .table th, .table td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
            color: black;
        }

        .table th {
            background-color: #007bff;
            color: white;
        }

        .table tr:nth-child(even) {
            background-color: rgba(128, 128, 128, 0.21);
        }

        .table tr:hover {
            background-color: #e0e0e0;
        }

        #searchInput, #filterSelect {
            margin: 10px 5px;
            padding: 5px;
        }
    </style>

    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div>
        <!-- Search input -->
        <input type="text" id="searchInput" placeholder="Search..." />

        <!-- Filter dropdown -->
        <label for="filterSelect">Filter by Room Type:</label>
        <select id="filterSelect">
            <option value="All">All</option>
            <option value="Suite Room">Suite Room</option>
            <option value="Standard Room">Standard Room</option>
            <option value="Deluxe Room">Deluxe Room</option>
        </select>

        <!-- GridView to display customer information -->
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table"
            AllowPaging="True" PageSize="10" OnPageIndexChanging="GridView1_PageIndexChanging">
            <Columns>
                <asp:BoundField DataField="BookingID" HeaderText="Customer ID" SortExpression="BookingID" />
                <asp:BoundField DataField="FirstName" HeaderText="Name" SortExpression="FirstName" />
                <asp:BoundField DataField="PhoneNumber" HeaderText="Contact Information" SortExpression="PhoneNumber" />
                <asp:BoundField DataField="EmailAddress" HeaderText="Email" SortExpression="EmailAddress" />
                <asp:BoundField DataField="CheckInDate" HeaderText="Check-in Date" SortExpression="CheckInDate" />
                <asp:BoundField DataField="CheckOutDate" HeaderText="Check-out Date" SortExpression="CheckOutDate" />
                <asp:BoundField DataField="HotelName" HeaderText="Room Type" SortExpression="HotelName" />
            </Columns>
        </asp:GridView>
    </div>

    <script>
        // NOTE: These client-side filters won't work with server-rendered GridView paging.
        // They only work properly if data is rendered in full on the page (not paged).
        // For server-side filtering, use ASP.NET controls or implement via postback.

        $(document).ready(function () {
            // Search
            $("#searchInput").on("keyup", function () {
                var value = $(this).val().toLowerCase();
                $(".table tr:not(:first)").filter(function () {
                    $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
                });
            });

            // Filter
            $("#filterSelect").on("change", function () {
                var filterValue = $(this).val().toLowerCase();
                $(".table tr:not(:first)").each(function () {
                    var roomType = $(this).find("td:last").text().toLowerCase();
                    if (filterValue === "all" || roomType === filterValue) {
                        $(this).show();
                    } else {
                        $(this).hide();
                    }
                });
            });
        });
    </script>
</asp:Content>
