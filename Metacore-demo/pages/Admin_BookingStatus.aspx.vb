Imports System.Data.SqlClient ' Import the necessary namespace for SQL Server

Partial Class Admin_BookingStatus
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Call a function to bind data to the GridView on the initial page load
            BindBookingStatusData()
        End If
    End Sub

    Private Sub BindBookingStatusData()

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String = "SELECT BookingID, CheckInDate, CheckOutDate FROM HotelBookings"

        SQL.ReadQuery(query)
        If SQL.SQLDR.Read Then
            gvBookingStatus.DataSource = SQL.SQLDR
            gvBookingStatus.DataBind()

        End If
    End Sub

    Protected Sub View_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim rowindex As Integer = -1
        If TypeOf sender Is Control Then
            Dim container As Control = DirectCast(sender, Control).NamingContainer
            If TypeOf container Is GridViewRow Then
                rowindex = DirectCast(container, GridViewRow).RowIndex
            End If
        End If

        If rowindex >= 0 AndAlso rowindex < gvBookingStatus.Rows.Count Then
            Dim BookingID As Integer
            If Integer.TryParse(gvBookingStatus.Rows(rowindex).Cells(0).Text, BookingID) Then

                Dim SQL As New SQLManager
                SQL.SetDatabase("demoproject")
                Dim query As String = "SELECT * FROM HotelBookings WHERE BookingID = @BookingID"

                SQL.AddParam("@BookingID", BookingID)

                SQL.ReadQuery(query)

                If SQL.SQLDR.Read Then

                    Dim script As String = String.Format("alert('Booking ID: {0}\nFirstname: {1}\nLastname: {2}\nPhoneNumber: {3}\nEmailAddress: {4}\nCheckInDate: {5}\nCheckInTime: {6}\nCheckOutDate: {7}\nCheckOutTime: {8}\nHotelName: {9}\nPropertyType: {10}\nFacilities: {11}\nMeals: {12}\nRoomFacilities: {13}\nBedPreference: {14}\nLocation: {15}\nPrice: {16}');",
                                     SQL.SQLDR("BookingID"),
                                     SQL.SQLDR("Firstname"),
                                     SQL.SQLDR("Lastname"),
                                     SQL.SQLDR("PhoneNumber"),
                                     SQL.SQLDR("EmailAddress"),
                                     SQL.SQLDR("CheckInDate"),
                                     SQL.SQLDR("CheckInTime"),
                                     SQL.SQLDR("CheckOutDate"),
                                     SQL.SQLDR("CheckOutTime"),
                                     SQL.SQLDR("HotelName"),
                                     SQL.SQLDR("PropertyType"),
                                     SQL.SQLDR("Facilities"),
                                     SQL.SQLDR("Meals"),
                                     SQL.SQLDR("RoomFacilities"),
                                     SQL.SQLDR("BedPreference"),
                                     SQL.SQLDR("Location"),
                                     SQL.SQLDR("Price"))

                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "ShowData", script, True)
                Else
                End If
            End If
        End If
    End Sub

End Class
