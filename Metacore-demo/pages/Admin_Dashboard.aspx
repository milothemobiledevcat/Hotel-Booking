<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Admin_Dashboard.aspx.vb" Inherits="Metacore_demo.Admin_Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Include Chart.js library -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        /* Add styles for the chart container */
        #chartContainer {
            width: 80%;
            margin: auto;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
        <div class="d-sm-flex align-items-center justify-content-between mb-4">
            <h1 class="h3 mb-0 text-gray-800">Dashboard</h1>
            <a href="#" class="d-none d-sm-inline-block btn btn-sm btn-primary shadow-sm">
                <i class="fas fa-download fa-sm text-white-50"></i>Generate Report
            </a>
        </div>

        <div class="row">
            <div class="col-md-6">
                <!-- Display GridView -->
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered">
                    <Columns>
                        <asp:BoundField DataField="HotelID" HeaderText="Hotel ID" />
                        <asp:BoundField DataField="HotelName" HeaderText="Hotel Name" />
                        <asp:BoundField DataField="Location" HeaderText="Location" />
                        <asp:BoundField DataField="Availability" HeaderText="Availability" />
                    </Columns>
                </asp:GridView>
            </div>
            
            <!-- Add a chart container -->
            <div class="col-md-6" id="chartContainer">
                <canvas id="myChart"></canvas>
            </div>
        </div>
    </div>

<script>
    // Sample data for the chart
    var chartData = {
        labels: ["Hotel 1", "Hotel 2", "Hotel 3"],
        datasets: [{
            label: 'Availability',
            data: [80, 60, 90], // Example availability values for each hotel
            backgroundColor: ['rgba(75, 192, 192, 0.2)', 'rgba(255, 99, 132, 0.2)', 'rgba(255, 205, 86, 0.2)'],
            borderColor: ['rgba(75, 192, 192, 1)', 'rgba(255, 99, 132, 1)', 'rgba(255, 205, 86, 1)'],
            borderWidth: 1
        }]
    };

    // Get the chart canvas and initialize the chart
    var ctx = document.getElementById('myChart').getContext('2d');
    var myChart = new Chart(ctx, {
        type: 'polarArea', // or 'pie'
        data: chartData
    });
</script>

</asp:Content>
