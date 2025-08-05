<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Booked.aspx.vb" Inherits="Metacore_demo.Booked" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  <style>
    /* Your existing CSS styles here */

    /* Additional styles for modal */
    .modal-content {
      background-color: #fff;
      border-radius: 5px;
    }
  </style>

  <!-- Bootstrap CSS -->
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <div class="container">
    <h2>Booking Status</h2>

    <table class="table">
      <tr>
        <th>Booking ID</th>
        <th>Customer Name</th>
        <th>Booking Date</th>
        <th>Booking Status</th>
        <th>Actions</th>
      </tr>
      <% ' Dummy data
          For i As Integer = 1 To 5
              Dim bookingId As Integer = i
              Dim customerName As String = "Customer " & i
              Dim bookingDate As DateTime = DateTime.Now.AddDays(i)
              Dim bookingStatus As String

              If i Mod 2 = 0 Then
                  bookingStatus = "completed"
              ElseIf i Mod 3 = 0 Then
                  bookingStatus = "canceled"
              Else
                  bookingStatus = "pending"
              End If
      %>
      <tr>
        <td><%= bookingId %></td>
        <td><%= customerName %></td>
        <td><%= bookingDate.ToString("yyyy-MM-dd") %></td>
        <td>
          <span class="status <%= bookingStatus %>">
            <%= bookingStatus %>
          </span>
        </td>
        <td class="action-buttons">
          <!-- Button to trigger the modal -->
          <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#viewModal<%= bookingId %>">
            View
          </button>
          <button>Cancel</button>
        </td>
      </tr>

      <!-- Bootstrap Modal -->
      <div class="modal fade" id="viewModal<%= bookingId %>" tabindex="-1" role="dialog" aria-labelledby="viewModalLabel<%= bookingId %>" aria-hidden="true">
        <div class="modal-dialog" role="document">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title" id="viewModalLabel<%= bookingId %>">Booking Details</h5>
              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body">
              <!-- Content for the modal -->
              <p>Booking ID: <%= bookingId %></p>
              <p>Customer Name: <%= customerName %></p>
              <p>Booking Date: <%= bookingDate.ToString("yyyy-MM-dd") %></p>
              <p>Booking Status: <%= bookingStatus %></p>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
            </div>
          </div>
        </div>
      </div>
      <% Next %>
    </table>
  </div>

  <!-- Bootstrap JS (jQuery and Popper.js are required) -->
  <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
  <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
</asp:Content>
