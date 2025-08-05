<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Master/Dashboard.Master" CodeBehind="Admin_BookingStatus.aspx.vb" Inherits="Metacore_demo.Admin_BookingStatus" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous" />
   
    <div class="container-fluid">
        <div class="table-responsive">
           <asp:GridView ID="gvBookingStatus" runat="server" AutoGenerateColumns="False" DataKeyNames="BookingID" CssClass="table table-striped custom-table">
                <Columns>
                  <asp:BoundField DataField="BookingID" HeaderText="Booking ID" ReadOnly="True" SortExpression="BookingID" HeaderStyle-BackColor="#007bff" HeaderStyle-ForeColor="White" />
        <asp:BoundField DataField="CheckInDate" HeaderText="Check In Date" SortExpression="CheckInDate" HeaderStyle-BackColor="#007bff" HeaderStyle-ForeColor="White" />
        <asp:BoundField DataField="CheckOutDate" HeaderText="Check Out Date" SortExpression="CheckOutDate" HeaderStyle-BackColor="#007bff" HeaderStyle-ForeColor="White" />
                    <asp:TemplateField HeaderText="Actions" HeaderStyle-BackColor="#007bff" HeaderStyle-ForeColor="White">
                        <ItemTemplate>
                            <asp:Button runat="server" ID="btnView" OnClick="View_Click" Text="View" CssClass="btn btn-primary m-1" />
                            <asp:Button runat="server" ID="btnCancel" Text="Cancel" CssClass="btn btn-danger m-1" />

                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- Include Bootstrap JS and Popper.js -->
       <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
</asp:Content>
