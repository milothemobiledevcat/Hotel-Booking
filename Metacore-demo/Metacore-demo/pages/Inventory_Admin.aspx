<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Inventory_Admin.aspx.vb" Inherits="Metacore_demo.Inventory_Admin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .inventory-container {
        }

        .search-and-sort {
            margin-bottom: 10px;
            display: flex;
            align-items: center;
        }

        label {
            margin-right: 10px;
        }

        #searchInput {
            padding: 5px;
            margin-right: 10px;
        }

        #sortOrder {
            padding: 5px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
            color:black;
        }

        #inventoryTable {
            color: black;
        }

        th {
            background-color: #007bff;
        }
    </style>
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="inventory-container">
        <h2>Inventory Management</h2>
        <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#exampleModal">
            Add item
        </button>

        <!-- Modal -->
        <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Enter an Item : </h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <form>
                            <div class="form-group">
                                <label for="itemId">Item ID:</label>
                                <input type="text" class="form-control" id="itemId" placeholder="Enter Item ID">
                            </div>
                            <div class="form-group">
                                <label for="itemName">Item Name:</label>
                                <input type="text" class="form-control" id="itemName" placeholder="Enter Item Name">
                            </div>
                            <div class="form-group">
                                <label for="quantity">Quantity:</label>
                                <input type="number" class="form-control" id="quantity" placeholder="Enter Quantity">
                            </div>
                        </form>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <button type="button" class="btn btn-primary">Save changes</button>
                    </div>
                </div>
            </div>
        </div>

     <input type="text" id="searchInput" placeholder="Search items..." oninput="debouncedSearchInventory()" />
        <label for="sortOrder">Items Sort Order:</label>
        <select id="sortOrder" onchange="sortTable()">
            <option value="lowToHigh">Low to High</option>
            <option value="highToLow">High to Low</option>
        </select>
<table class="inventory-container" style="margin-top: 10px;">
            <thead>
                <tr>
                    <th>Item ID</th>
                    <th>Item Name</th>
                    <th>Quantity</th>
                </tr>
            </thead>
            <tbody>
                <!-- Dummy Data (Replace with actual data from your backend) -->
                <tr>
                    <td>001</td>
                    <td>Soap</td>
                    <td>50</td>
                </tr>
                <tr>
                    <td>002</td>
                    <td>Shampoo</td>
                    <td>30</td>
                </tr>
                <tr>
                    <td>003</td>
                    <td>Towel</td>
                    <td>25</td>
                </tr>
                <tr>
                    <td>004</td>
                    <td>Laptop</td>
                    <td>10</td>
                </tr>
                <tr>
                    <td>005</td>
                    <td>Chair</td>
                    <td>20</td>
                </tr>
                <tr>
                    <td>006</td>
                    <td>Toothbrush</td>
                    <td>40</td>
                </tr>
                <tr>
                    <td>007</td>
                    <td>Toothpaste</td>
                    <td>40</td>
                </tr>
                <tr>
                    <td>008</td>
                    <td>Slippers</td>
                    <td>30</td>
                </tr>
                <tr>
                    <td>009</td>
                    <td>Hairdryer</td>
                    <td>15</td>
                </tr>
                <tr>
                    <td>010</td>
                    <td>Iron</td>
                    <td>15</td>
                </tr>
                <tr>
                    <td>011</td>
                    <td>Ironing Board</td>
                    <td>15</td>
                </tr>
                <tr>
                    <td>012</td>
                    <td>Coffee Maker</td>
                    <td>10</td>
                </tr>
                <tr>
                    <td>013</td>
                    <td>Kettle</td>
                    <td>10</td>
                </tr>
                <tr>
                    <td>014</td>
                    <td>Mini Fridge</td>
                    <td>10</td>
                </tr>
                <tr>
                    <td>015</td>
                    <td>Hangers</td>
                    <td>30</td>
                </tr>
                <tr>
                    <td>016</td>
                    <td>Bed Linens</td>
                    <td>25</td>
                </tr>
                <tr>
                    <td>017</td>
                    <td>Pillow</td>
                    <td>20</td>
                </tr>
                <tr>
                    <td>018</td>
                    <td>Room Service Menu</td>
                    <td>5</td>
                </tr>
                <tr>
                    <td>019</td>
                    <td>Television</td>
                    <td>10</td>
                </tr>
                <tr>
                    <td>020</td>
                    <td>Phone</td>
                    <td>10</td>
                </tr>
                <tr>
            </tbody>
        </table>



        <script>
            function searchInventory() {
                var input, filter, table, tr, td, i, txtValue;
                input = document.getElementById("searchInput");
                filter = input.value.toUpperCase();
                table = document.getElementById("inventoryTable");
                tr = table.getElementsByTagName("tr");

                for (i = 0; i < tr.length; i++) {
                    td = tr[i].getElementsByTagName("td")[1]; // Search in the second column (Item Name)
                    if (td) {
                        txtValue = td.textContent || td.innerText;
                        if (txtValue.toUpperCase().indexOf(filter) > -1) {
                            tr[i].style.display = "";
                        } else {
                            tr[i].style.display = "none";
                        }
                    }
                }
            }

            // Function to sort the inventory table based on quantity
            function sortTable() {
                var table, rows, switching, i, x, y, shouldSwitch;
                table = document.getElementById("inventoryTable");
                switching = true;
                var sortOrder = document.getElementById("sortOrder").value;

                while (switching) {
                    switching = false;
                    rows = table.rows;

                    for (i = 1; i < (rows.length - 1); i++) {
                        shouldSwitch = false;
                        x = parseInt(rows[i].getElementsByTagName("td")[2].innerText);
                        y = parseInt(rows[i + 1].getElementsByTagName("td")[2].innerText);

                        if (sortOrder === "lowToHigh" ? x > y : x < y) {
                            shouldSwitch = true;
                            break;
                        }
                    }

                    if (shouldSwitch) {
                        rows[i].parentNode.insertBefore(rows[i + 1], rows[i]);
                        switching = true;
                    }
                }
            }
        </script>
</asp:Content>
