Imports System.Data.SqlClient ' Assuming you are using SQL Server

Public Class CustomerInfo
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            BindCustomerData()
        End If
    End Sub

    Private Sub BindCustomerData()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")

        Dim query As String = "SELECT BookingID, FirstName, PhoneNumber, EmailAddress, CheckInDate, CheckOutDate, HotelName FROM HotelBookings"
        SQL.ReadQuery(query)

        Dim dataTable As New DataTable()

        If SQL.SQLDR.HasRows Then
            dataTable.Load(SQL.SQLDR)
            GridView1.DataSource = dataTable
            GridView1.DataBind()
        End If

        SQL.SQLDR.Close()
    End Sub

    Protected Sub GridView1_PageIndexChanging(sender As Object, e As GridViewPageEventArgs)
        GridView1.PageIndex = e.NewPageIndex
        BindCustomerData() ' Correct method name
    End Sub

End Class
