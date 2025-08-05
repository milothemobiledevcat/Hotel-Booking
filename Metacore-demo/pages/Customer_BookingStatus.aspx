<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Customer_Dashboard.Master" CodeBehind="Customer_BookingStatus.aspx.vb" Inherits="Metacore_demo.Customer_BookingStatus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <h2>Booking Status</h2>
    <asp:GridView ID="GridViewBookingStatus" runat="server" AutoGenerateColumns="False" DataKeyNames="BookingID">
        <Columns>
            <asp:BoundField DataField="BookingID" HeaderText="Booking ID" ReadOnly="True" SortExpression="BookingID" />
            <asp:BoundField DataField="CheckInDate" HeaderText="Check In Date" SortExpression="CheckInDate" />
            <asp:BoundField DataField="CheckOutDate" HeaderText="Check Out Date" SortExpression="CheckOutDate" />
        </Columns>
    </asp:GridView>
</asp:Content>
