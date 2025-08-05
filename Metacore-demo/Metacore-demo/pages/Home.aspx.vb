Imports System.Data.SqlClient

Public Class Home2
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Add any initialization logic here
    End Sub

    Protected Sub btnCheckAvailability_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnCheckAvailability.Click
        ' Get user input from the form
        Dim checkinDate As String = txtCheckinDate.Text
        Dim checkoutDate As String = txtCheckoutDate.Text
        Dim bedPreference As String = ddlBedPreference.SelectedValue
        Dim guests As String = ddlGuests.SelectedValue

        ' Get the UserID from the session (assuming you have set it after the user logs in)
        Dim userID As Integer = Convert.ToInt32(Session("UserID"))

        ' Store the data in the database
        SaveBookingData(userID, checkinDate, checkoutDate, bedPreference, guests)

        ' You can add additional logic or redirect the user to another page after saving the data
    End Sub

    Private Sub SaveBookingData(ByVal userID As Integer, ByVal checkinDate As String, ByVal checkoutDate As String, ByVal bedPreference As String, ByVal guests As String)
        ' Replace the connection string with your own database connection details
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"

        Using connection As New SqlConnection(connectionString)
            Using command As New SqlCommand()
                command.Connection = connection
                command.CommandType = System.Data.CommandType.Text
                ' Use parameterized query to prevent SQL injection
                command.CommandText = "INSERT INTO roomcheckin (UserID, checkin, checkout, bedpref, guests) VALUES (@userID, @checkin, @checkout, @bedpref, @guests)"

                ' Add parameters to the query
                command.Parameters.AddWithValue("@userID", userID)
                command.Parameters.AddWithValue("@checkin", checkinDate)
                command.Parameters.AddWithValue("@checkout", checkoutDate)
                command.Parameters.AddWithValue("@bedpref", bedPreference)
                command.Parameters.AddWithValue("@guests", guests)

                Try
                    connection.Open()
                    command.ExecuteNonQuery()
                Catch ex As Exception
                    ' Handle the exception, e.g., log it or display an error message
                End Try
            End Using
        End Using
    End Sub
End Class
