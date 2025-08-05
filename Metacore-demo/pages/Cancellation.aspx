<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Cancellation.aspx.vb" Inherits="Metacore_demo.Cancellation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="styles.css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .admin-dashboard {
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
            padding: 13px;
            text-align: left;
            color: black;
        }

        th {
            background-color: #007bff;
        }
    </style>
    <div class="admin-dashboard">
        <h1>Cancellation Tracking</h1>

        <!-- Cancellation List Table -->
        <table id="cancellationTable">
            <thead>
                <tr>
                    <th>Booking ID</th>
                    <th>Customer Name</th>
                    <th>Hotel Name</th>
                    <th>Cancellation Date</th>
                </tr>
            </thead>
            <tbody>
                <%-- Populate table rows server-side using VB.NET --%>
                <% Dim cancellationData = GetCancellationData() %>
                <% For Each cancellation In cancellationData %>
                    <tr>
                        <td><%= cancellation.BookingId %></td>
                        <td><%= cancellation.CustomerName %></td>
                        <td><%= cancellation.HotelName %></td>
                        <td><%= cancellation.CancellationDate.ToString("yyyy-MM-dd HH:mm:ss") %></td>
                    </tr>
                <% Next %>
            </tbody>
        </table>
    </div>
</asp:Content>
