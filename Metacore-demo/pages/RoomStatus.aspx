<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="RoomStatus.aspx.vb" Inherits="Metacore_demo.RoomStatus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body {
            background-color: #f5f5f5;
            color: #333;
            font-family: Arial, sans-serif;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }

        .btn-green {
            background-color: #4CAF50; /* Green */
            color: white;
        }

        .btn-red {
            background-color: #EF5350; /* Red */
            color: white;
        }

        .btn-yellow {
            background-color: #FFCA28; /* Yellow */
            color: #333;
        }
    </style>


    <script>
        $(document).ready(function () {
            // Sample room data (replace with your actual data)
            var roomData = [
                { roomNumber: 101, status: 'Occupied' },
                { roomNumber: 102, status: 'Available' },
                { roomNumber: 103, status: 'Reserved' },
                { roomNumber: 104, status: 'Occupied' },
                { roomNumber: 105, status: 'Available' },
                { roomNumber: 106, status: 'Reserved' },
                { roomNumber: 107, status: 'Available' },
                { roomNumber: 108, status: 'Occupied' },
                { roomNumber: 109, status: 'Reserved' },
                { roomNumber: 110, status: 'Occupied' },
            ];

            // Generate room status table
            var tableHtml = '<div class="container"><h2>Room Status Overview</h2><table><thead><tr><th>Room Number</th><th>Status</th><th>Action</th></tr></thead><tbody>';

            roomData.forEach(function (room) {
                var btnClass = '';
                switch (room.status) {
                    case 'Occupied':
                        btnClass = 'btn-red';
                        break;
                    case 'Available':
                        btnClass = 'btn-green';
                        break;
                    case 'Reserved':
                        btnClass = 'btn-yellow';
                        break;
                    default:
                        break;
                }

                tableHtml += '<tr><td>' + room.roomNumber + '</td><td>' + room.status + '</td><td><button class="btn ' + btnClass + '">Action</button></td></tr>';
            });

            tableHtml += '</tbody></table></div>';

            // Display the table in the designated div
            $('#roomStatusTable').html(tableHtml);
        });
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div id="roomStatusTable"></div>
</asp:Content>
