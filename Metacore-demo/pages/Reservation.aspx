<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Reservation.aspx.vb" Inherits="Metacore_demo.Reservation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
          body {
            font-family: Arial, sans-serif;
        }

        .reservation-container {
                 width: 100%;
            border-collapse: collapse;
            margin-top: 20px
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px; /* Increase padding for better spacing */
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="reservation-container">
        <h2>Reservation Management</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Check-In Date</th>
                <th>Check-Out Date</th>
                <th>Room Type</th>
                <th>Action</th>
            </tr>
            <asp:Repeater ID="ReservationRepeater" runat="server">
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("ID") %></td>
                        <td><%# Eval("FullName") %></td>
                        <td><%# Eval("Email") %></td>
                        <td><%# Eval("CheckInDate") %></td>
                        <td><%# Eval("CheckOutDate") %></td>
                        <td><%# Eval("RoomType") %></td>
                        <td><a href="#" onclick="cancelReservation(<%# Eval("ID") %>); return false;">Cancel</a></td>
                    </tr>
                </ItemTemplate>
            </asp:Repeater>
        </table>
    </div>

    <script>
        function cancelReservation(reservationId) {
            // Dummy function for canceling reservations
            alert('Reservation canceled with ID ' + reservationId);
            // In a real scenario, you would send a request to the server to cancel the reservation
        }
    </script>
</asp:Content>
