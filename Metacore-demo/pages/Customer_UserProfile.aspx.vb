Imports System.Data.SqlClient ' Add this import if you're using SQL Server as the database provider
Imports System.Data

Public Class Customer_UserProfile
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Check if the email is stored in the session
            If Session("email") IsNot Nothing Then
                ' Get the user's email from the session
                Dim userEmail As String = Session("email").ToString()


                ' Example: Display a welcome message along with the user's email in a label               
                lblUserEmail.Text = "Welcome, " & userEmail

                ' Load and display other user-specific data
                LoadUserProfileData(userEmail)
                LoadUserProfileDataForModal(userEmail)
            Else
                ' Handle the case when the email is not found in the session (user not logged in)
                ' You might want to redirect the user to the login page or take appropriate action
                Response.Redirect("Loginpage.aspx")
            End If
        End If
    End Sub

    Private Sub LoadUserProfileDataForModal(ByVal userEmail As String)
        ' Placeholder for database connection string
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"

        ' Placeholder for SQL query to retrieve user-specific data
        Dim query As String = "SELECT fname, lname, email, phone, barangay, address, city, zip FROM useraccounts WHERE email = @Email"

        Using connection As New SqlConnection(connectionString)
            Using command As New SqlCommand(query, connection)
                ' Add parameters to the SQL query
                command.Parameters.AddWithValue("@Email", userEmail)

                Try
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()

                    If reader.Read() Then
                        ' Populate textboxes in the modal with user-specific data
                        txtUpdateFirstname.Text = reader("fname").ToString()
                        txtUpdateLastname.Text = reader("lname").ToString()
                        txtUpdateEmail.Text = reader("email").ToString()
                        txtUpdatePhoneNumber.Text = reader("phone").ToString()
                        txtUpdateBaranggay.Text = reader("barangay").ToString()
                        txtUpdateStreetAddress.Text = reader("address").ToString()
                        txtUpdatelocation.Text = reader("city").ToString()
                        txtUpdateZipCode.Text = reader("zip").ToString()
                    Else
                        ' Handle case when user data is not found
                        ' You can display a message or take appropriate action
                    End If

                    reader.Close()
                Catch ex As Exception
                    ' Handle database-related errors
                    ' You can log the error, display a message, or take appropriate action
                End Try
            End Using
        End Using
    End Sub

    Private Sub LoadUserProfileData(ByVal userEmail As String)
        ' Placeholder for database connection string
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"

        ' Placeholder for SQL query to retrieve user-specific data
        Dim query As String = "SELECT fname, lname, email, phone, barangay, address, city, zip FROM useraccounts WHERE email = @Email"

        Using connection As New SqlConnection(connectionString)
            Using command As New SqlCommand(query, connection)
                ' Add parameters to the SQL query
                command.Parameters.AddWithValue("@Email", userEmail)

                Try
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()

                    If reader.Read() Then
                        ' Populate textboxes with user-specific data
                        txtFirstName.Text = reader("fname").ToString()
                        txtLastName.Text = reader("lname").ToString()
                        txtEmail.Text = reader("email").ToString()
                        txtPhoneNumber.Text = reader("phone").ToString()
                        txtBaranggay.Text = reader("barangay").ToString()
                        txtStreetAddress.Text = reader("address").ToString()
                        txtCity.Text = reader("city").ToString()
                        txtZipCode.Text = reader("zip").ToString()
                    Else
                        ' Handle case when user data is not found
                        ' You can display a message or take appropriate action
                    End If

                    reader.Close()
                Catch ex As Exception
                    ' Handle database-related errors
                    ' You can log the error, display a message, or take appropriate action
                End Try
            End Using
        End Using
    End Sub

    Protected Sub btnUpdateProfile_Click(sender As Object, e As EventArgs) Handles btnUpdateProfile.Click

        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "ShowUpdateProfileModal", "$('#UpdateProfile').modal('show');", True)
    End Sub

    Protected Sub btnProfile_Click(sender As Object, e As EventArgs) Handles btnSaveProfile.Click
        ' Get the updated profile information from the modal
        Dim updatedFirstname As String = txtUpdateFirstname.Text
        Dim updatedLastname As String = txtUpdateLastname.Text
        Dim updatedEmail As String = txtUpdateEmail.Text
        Dim updatedPhoneNumber As String = txtUpdatePhoneNumber.Text
        Dim updatedBaranggay As String = txtUpdateBaranggay.Text
        Dim updatedStreetAddress As String = txtUpdateStreetAddress.Text
        Dim updatedLocation As String = txtUpdatelocation.Text
        Dim updatedZipCode As String = txtUpdateZipCode.Text

        ' Placeholder for database connection string
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"

        ' Placeholder for SQL query to update user-specific data
        Dim updateQuery As String = "UPDATE useraccounts SET fname = @Firstname, lname = @Lastname, email = @Email, " &
                                "phone = @PhoneNumber, barangay = @Baranggay, address = @StreetAddress, " &
                                "city = @Location, zip = @ZipCode WHERE email = @OriginalEmail"

        Using connection As New SqlConnection(connectionString)
            Using command As New SqlCommand(updateQuery, connection)
                ' Add parameters to the SQL query
                command.Parameters.AddWithValue("@Firstname", updatedFirstname)
                command.Parameters.AddWithValue("@Lastname", updatedLastname)
                command.Parameters.AddWithValue("@Email", updatedEmail)
                command.Parameters.AddWithValue("@PhoneNumber", updatedPhoneNumber)
                command.Parameters.AddWithValue("@Baranggay", updatedBaranggay)
                command.Parameters.AddWithValue("@StreetAddress", updatedStreetAddress)
                command.Parameters.AddWithValue("@Location", updatedLocation)
                command.Parameters.AddWithValue("@ZipCode", updatedZipCode)
                command.Parameters.AddWithValue("@OriginalEmail", Session("email").ToString())

                Try
                    connection.Open()
                    ' Execute the update query
                    Dim rowsAffected As Integer = command.ExecuteNonQuery()

                    If rowsAffected > 0 Then
                        ' Successful update, you may want to display a success message
                        ' and re-load the user profile data
                        LoadUserProfileData(updatedEmail)

                        Dim script As String = "Swal.fire({
                                icon: 'success',
                                title: 'Update Successful',
                                text: 'Your profile has been updated successfully!',
                                showConfirmButton: false,
                                timer: 2000  // Close the alert after 2 seconds
                            });"

                        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "SuccessAlert", script, True)



                        ' Close the modal after successful update                       
                    Else
                    ' Handle the case when no rows were affected (update unsuccessful)
                    ' You may want to display an error message
                    End If
                Catch ex As Exception
                    ' Handle database-related errors
                    ' You can log the error, display a message, or take appropriate action
                End Try
            End Using
        End Using
    End Sub




End Class
