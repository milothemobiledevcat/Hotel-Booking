<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Maintenance_Request.aspx.vb" Inherits="Metacore_demo.Maintenance_Request" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <style>
        /* Minimalist Maintenance Request CSS */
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

        .request-container {
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }

        .form-control {
            flex-grow: 1;
            margin-right: 10px;
        }

        .submit-btn {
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
        <h2>Maintenance Request</h2>


        <table>
            <thead>
                <tr>
                    <th>Request ID</th>
                    <th>Date</th>
                    <th>Request Description</th>
                </tr>
            </thead>
            <tbody id="requestTableBody"></tbody>
        </table>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="maintenance-request.js"></script>

    <script>
        // Dummy maintenance request data
        var maintenanceRequestData = [
            { id: 1, date: '01/01/2024', description: 'Fix broken light in Room 101' },
            { id: 2, date: '01/02/2024', description: 'Unclog drain in Room 102' },
            { id: 3, date: '01/03/2024', description: 'Repair leaky faucet in Room 103' },
            { id: 4, date: '01/04/2024', description: 'Replace faulty thermostat in Room 104' },
            { id: 5, date: '01/05/2024', description: 'Fix TV connectivity issue in Room 105' },
            { id: 6, date: '01/06/2024', description: 'Repair broken chair in Room 106' },
            { id: 7, date: '01/07/2024', description: 'Fix creaky door in Room 107' },
            { id: 8, date: '01/08/2024', description: 'Replace worn-out carpet in Room 108' },
            { id: 9, date: '01/09/2024', description: 'Unclog toilet in Room 109' },
            { id: 10, date: '01/10/2024', description: 'Fix AC unit in Room 110' }
        ];

        // Submit maintenance request
        function submitRequest() {
            var requestInput = $('#requestInput').val().trim();
            if (requestInput !== '') {
                var request = {
                    id: maintenanceRequestData.length + 1,
                    date: new Date().toLocaleDateString(),
                    description: requestInput
                };

                maintenanceRequestData.unshift(request); // Add the new request to the beginning of the array
                displayMaintenanceRequests();
                $('#requestInput').val(''); // Clear the input field
            }
        }

        // Display maintenance requests in table
        function displayMaintenanceRequests() {
            var requestHtml = '';
            maintenanceRequestData.forEach(function (request) {
                requestHtml += '<tr>';
                requestHtml += '<td>' + request.id + '</td>';
                requestHtml += '<td>' + request.date + '</td>';
                requestHtml += '<td>' + request.description + '</td>';
                requestHtml += '</tr>';
            });

            $('#requestTableBody').html(requestHtml);
        }

        // Initial display of maintenance requests
        displayMaintenanceRequests();
    </script>
</asp:Content>