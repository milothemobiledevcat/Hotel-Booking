<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Scheduled_Maintenance.aspx.vb" Inherits="Metacore_demo.Scheduled_Maintenance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <!-- Add any additional stylesheets or scripts here -->
    <style>
        /* Add your custom styles here */
        body {
            color: #343a40;
        }

        .container {
            margin-top: 20px;
        }

        h2 {
            color: black;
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

        /* Button colors based on status */
        .btn-green {
            background-color: #4CAF50;
            color: white;
        }

        .btn-red {
            background-color: #EF5350;
            color: white;
        }

        .btn-yellow {
            background-color: #FFCA28;
            color: #343a40;
        }

        .btn-blue {
            background-color: #007bff;
            color: #ffffff;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2>Scheduled Maintenance</h2>

        <table class="table">
            <thead>
                <tr>
                    <th>Maintenance ID</th>
                    <th>Task Description</th>
                    <th>Assigned To</th>
                    <th>Status</th>
                    <th>Scheduled Date</th>
                </tr>
            </thead>
            <tbody>
                <!-- Add 10 rows with data here -->
                <tr>
                    <td>1</td>
                    <td>HVAC System Check</td>
                    <td>John Doe</td>
                    <td>
                        <button class="btn btn-blue">Scheduled</button></td>
                    <td>2024-01-15</td>
                </tr>
                <tr>
                    <td>2</td>
                    <td>Pool Maintenance</td>
                    <td>Jane Smith</td>
                    <td>
                        <button class="btn btn-red">In Progress</button></td>
                    <td>2024-01-20</td>
                </tr>
                <tr>
                    <td>3</td>
                    <td>Electrical Inspection</td>
                    <td>Bob Johnson</td>
                    <td>
                        <button class="btn btn-yellow">Pending</button></td>
                    <td>2024-01-25</td>
                </tr>
                <tr>
                    <td>4</td>
                    <td>Fire Safety Drill</td>
                    <td>Alice Brown</td>
                    <td>
                        <button class="btn btn-success">Completed</button></td>
                    <td>2024-01-30</td>
                </tr>
                <tr>
                    <td>5</td>
                    <td>Roof Inspection</td>
                    <td>Chris White</td>
                    <td>
                        <button class="btn btn-blue">Scheduled</button></td>
                    <td>2024-02-05</td>
                </tr>
                <tr>
                    <td>6</td>
                    <td>Elevator Maintenance</td>
                    <td>Emily Davis</td>
                    <td>
                        <button class="btn btn-red">In Progress</button></td>
                    <td>2024-02-10</td>
                </tr>
                <tr>
                    <td>7</td>
                    <td>Groundskeeping</td>
                    <td>Michael Wilson</td>
                    <td>
                        <button class="btn btn-yellow">Pending</button></td>
                    <td>2024-02-15</td>
                </tr>
                <tr>
                    <td>8</td>
                    <td>Painting</td>
                    <td>Sarah Miller</td>
                    <td>
                        <button class="btn btn-success">Completed</button></td>
                    <td>2024-02-20</td>
                </tr>
                <tr>
                    <td>9</td>
                    <td>Plumbing Check</td>
                    <td>Daniel Anderson</td>
                    <td>
                        <button class="btn btn-blue">Scheduled</button></td>
                    <td>2024-02-25</td>
                </tr>
                <tr>
                    <td>10</td>
                    <td>Security System Upgrade</td>
                    <td>Olivia Thomas</td>
                    <td>
                        <button class="btn btn-red">In Progress</button></td>
                    <td>2024-03-01</td>
                </tr>
                <!-- Add more rows as needed -->
            </tbody>
        </table>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Add any additional scripts here -->
</asp:Content>
