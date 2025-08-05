
<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Work_Management.aspx.vb" Inherits="Metacore_demo.Work_Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
       <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
   
    <style>
        /* Add your custom styles here */
        body {
            background-color: #f8f9fa;
            color: #343a40;
        }

        .container {
            margin-top: 20px;
        }

        h2 {
            color: #000000;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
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

        /* Custom color schemes for task status */

        .status-scheduled {
            background-color: #007bff;
            color: #ffffff;
        }

        .pending {
            background-color: #ffc107;
            color: #000000;
        }

        .not-started {
            background-color: #6c757d;
            color: #ffffff;
        }

        .completed {
            background-color: #28a745;
            color: #ffffff;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2>Employee Work Management</h2>

        <table class="table">
            <thead>
                <tr>
                    <th>Task ID</th>
                    <th>Task Name</th>
                    <th>Assignee</th>
                    <th>Status</th>
                    <th>Due Date</th>
                </tr>
            </thead>
            <tbody>
                <!-- Add 10 rows with data here -->
                <tr>
                    <td>1</td>
                    <td>Room Cleaning</td>
                    <td>John Doe</td>
                    <td>
                        <asp:Button ID="btnInProgress1" runat="server" CssClass="btn btn-primary in-progress" Text="In Progress" Enabled="false" />
                    </td>
                    <td>2024-01-15</td>
                </tr>
                <tr>
                    <td>2</td>
                    <td>Front Desk Check-in</td>
                    <td>Jane Smith</td>
                    <td>
                        <asp:Button ID="btnCompleted1" runat="server" CssClass="btn btn-success completed" Text="Completed" Enabled="false" />
                    </td>
                    <td>2024-01-20</td>
                </tr>
                <tr>
                    <td>3</td>
                    <td>Conference Room Setup</td>
                    <td>Bob Johnson</td>
                    <td>
                        <asp:Button ID="btnNotStarted1" runat="server" CssClass="btn btn-danger not-started" Text="Not Started" Enabled="false" />
                    </td>
                    <td>2024-01-25</td>
                </tr>
                <tr>
                    <td>4</td>
                    <td>Guest Check-out</td>
                    <td>Alice Williams</td>
                    <td>
                        <asp:Button ID="btnPending1" runat="server" CssClass="btn btn-warning pending" Text="Pending" Enabled="false" />
                    </td>
                    <td>2024-02-01</td>
                </tr>
                <tr>
                    <td>5</td>
                    <td>Pool Maintenance</td>
                    <td>Michael Brown</td>
                    <td>
                        <asp:Button ID="btnInProgress2" runat="server" CssClass="btn btn-primary in-progress" Text="In Progress" Enabled="false" />
                    </td>
                    <td>2024-02-05</td>
                </tr>
                <tr>
                    <td>6</td>
                    <td>Laundry Services</td>
                    <td>Susan Davis</td>
                    <td>
                        <asp:Button ID="btnCompleted2" runat="server" CssClass="btn btn-success completed" Text="Completed" Enabled="false" />
                    </td>
                    <td>2024-02-10</td>
                </tr>
                <tr>
                    <td>7</td>
                    <td>Security Patrol</td>
                    <td>Chris Wilson</td>
                    <td>
                        <asp:Button ID="btnNotStarted2" runat="server" CssClass="btn btn-danger not-started" Text="Not Started" Enabled="false" />
                    </td>
                    <td>2024-02-15</td>
                </tr>
                <tr>
                    <td>8</td>
                    <td>Breakfast Service</td>
                    <td>Mary Johnson</td>
                    <td>
                        <asp:Button ID="btnPending2" runat="server" CssClass="btn btn-warning pending" Text="Pending" Enabled="false" />
                    </td>
                    <td>2024-02-20</td>
                </tr>
                <tr>
                    <td>9</td>
                    <td>Meeting Room Reservation</td>
                    <td>David Miller</td>
                    <td>
                        <asp:Button ID="btnInProgress3" runat="server" CssClass="btn btn-primary in-progress" Text="In Progress" Enabled="false" />
                    </td>
                    <td>2024-02-25</td>
                </tr>
                <tr>
                    <td>10</td>
                    <td>Room Service</td>
                    <td>Emily Davis</td>
                    <td>
                        <asp:Button ID="btnCompleted3" runat="server" CssClass="btn btn-success completed" Text="Completed" Enabled="false" />
                    </td>
                    <td>2024-03-01</td>
                </tr>
            </tbody>
        </table>
    </div>
    <!-- Add any additional scripts here -->
</asp:Content>