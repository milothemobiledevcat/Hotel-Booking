<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="RoomDetails.aspx.vb" Inherits="Metacore_demo.RoomDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Minimalist Room Details CSS */
        body {
            background-color: #f8f9fa;
            color: #343a40;
        }

        .container {
            margin-top: 12px;
        }

        h2 {
            color: #000000;
        }

        .search-container {
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }

        .search-input {
            flex-grow: 1;
            padding: 8px;
            border: 1px solid #ced4da;
        }

        .search-btn {
            background-color: #007bff;
            color: #ffffff;
            border: none;
            padding: 8px 16px;
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: #ffffff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #dee2e6;
        }

        th {
            background-color: #007bff;
            color: #ffffff;
        }

        tbody tr:hover {
            background-color: #f8f9fa;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2>Room Details</h2>

        <div class="search-container">
            <input type="text" id="searchInput" class="search-input" placeholder="Search...">
            <button onclick="search()" class="search-btn">Search</button>
        </div>

        <table>
            <thead>
                <tr>
                    <th>Room Number</th>
                    <th>Status</th>
                    <th>Type</th>
                    <th>Price</th>
                    <th>Amenities</th>
                </tr>
            </thead>
            <tbody id="roomDetailsTableBody"></tbody>
        </table>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="room-details.js"></script>

    <script>
        // Dummy room details data
        var roomDetailsData = [
            { roomNumber: 101, status: 'Occupied', type: 'Deluxe Room', price: '$150 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV', 'Mini Bar'] },
            { roomNumber: 102, status: 'Available', type: 'Standard Room', price: '$100 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV'] },
            { roomNumber: 103, status: 'Occupied', type: 'Suite', price: '$200 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV', 'Minibar', 'Balcony'] },
            { roomNumber: 104, status: 'Available', type: 'Standard Room', price: '$100 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV'] },
            { roomNumber: 105, status: 'Occupied', type: 'Deluxe Room', price: '$150 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV', 'Mini Bar'] },
            { roomNumber: 106, status: 'Available', type: 'Suite', price: '$200 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV', 'Minibar', 'Balcony'] },
            { roomNumber: 107, status: 'Occupied', type: 'Standard Room', price: '$100 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV'] },
            { roomNumber: 108, status: 'Available', type: 'Deluxe Room', price: '$150 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV', 'Mini Bar'] },
            { roomNumber: 109, status: 'Occupied', type: 'Suite', price: '$200 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV', 'Minibar', 'Balcony'] },
            { roomNumber: 110, status: 'Available', type: 'Standard Room', price: '$100 per night', amenities: ['Free Wi-Fi', 'Air Conditioning', 'TV'] }
            // Add more room data as needed
        ];

        // Display room details in table
        function displayRoomDetails() {
            var roomDetailsHtml = '';
            roomDetailsData.forEach(function (room) {
                roomDetailsHtml += '<tr>';
                roomDetailsHtml += '<td>' + room.roomNumber + '</td>';
                roomDetailsHtml += '<td>' + room.status + '</td>';
                roomDetailsHtml += '<td>' + room.type + '</td>';
                roomDetailsHtml += '<td>' + room.price + '</td>';
                roomDetailsHtml += '<td>' + room.amenities.join(', ') + '</td>';
                roomDetailsHtml += '</tr>';
            });

            $('#roomDetailsTableBody').html(roomDetailsHtml);
        }

        // Search function (dummy search logic)
        function search() {
            var searchInput = $('#searchInput').val().toLowerCase();
            var filteredData = roomDetailsData.filter(function (room) {
                return (
                    room.roomNumber.toString().includes(searchInput) ||
                    room.status.toLowerCase().includes(searchInput) ||
                    room.type.toLowerCase().includes(searchInput) ||
                    room.price.toLowerCase().includes(searchInput) ||
                    room.amenities.join(', ').toLowerCase().includes(searchInput)
                );
            });

            // Update the displayed table with the filtered data
            roomDetailsData = filteredData;
            displayRoomDetails();
        }

        // Initial display of room details
        displayRoomDetails();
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
        function getStatusBackgroundColor(status) {
            switch (status.toLowerCase()) {
                case 'occupied':
                    return '#ffcccc'; // Light red background for 'Occupied'
                case 'available':
                    return '#ccffcc'; // Light green background for 'Available'
                default:
                    return ''; // Default background color
            }
        }

        // Display room details in table
        function displayRoomDetails() {
            var roomDetailsHtml = '';
            roomDetailsData.forEach(function (room) {
                roomDetailsHtml += '<tr>';
                roomDetailsHtml += '<td>' + room.roomNumber + '</td>';
                // Add the background color for status based on the room status
                roomDetailsHtml += '<td style="background-color:' + getStatusBackgroundColor(room.status) + '">' + room.status + '</td>';
                roomDetailsHtml += '<td>' + room.type + '</td>';
                roomDetailsHtml += '<td>' + room.price + '</td>';
                roomDetailsHtml += '<td>' + room.amenities.join(', ') + '</td>';
                roomDetailsHtml += '</tr>';
            });

            $('#roomDetailsTableBody').html(roomDetailsHtml);
        }

    </script>
</asp:Content>
