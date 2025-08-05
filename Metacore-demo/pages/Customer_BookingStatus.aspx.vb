Imports System.Data.SqlClient ' Import the necessary namespace for SQL Server

Partial Class Customer_BookingStatus
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Call a function to bind data to the GridView on the initial page load
            BindBookingStatusData()
        End If
    End Sub

    Private Sub BindBookingStatusData()
        ' You'll need to replace the connection string and query with your actual data source
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"
        Dim query As String = "SELECT BookingID, CheckInDate, CheckOutDate FROM HotelBookings"

        Using sqlConnection As New SqlConnection(connectionString)
            Using sqlCommand As New SqlCommand(query, sqlConnection)
                Try
                    sqlConnection.Open()

                    ' Use a SqlDataAdapter to fill a DataTable with the results of the query
                    Dim dataTable As New DataTable()
                    Using sqlDataAdapter As New SqlDataAdapter(sqlCommand)
                        sqlDataAdapter.Fill(dataTable)
                    End Using

                    ' Bind the DataTable to the GridView
                    GridViewBookingStatus.DataSource = dataTable
                    GridViewBookingStatus.DataBind()
                Catch ex As Exception
                    ' Handle any exceptions (e.g., log or display an error message)
                    ' You may want to replace this with proper error handling for your application
                    Throw New Exception("Error retrieving booking data: " & ex.Message)
                Finally
                    sqlConnection.Close()
                End Try
            End Using
        End Using
    End Sub
End Class
