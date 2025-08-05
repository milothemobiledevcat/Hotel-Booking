Imports System
Imports System.Data
Imports System.Data.SqlClient

Partial Class Customer_ChangePassword
    Inherits System.Web.UI.Page

    Protected Sub btnChangePassword_Click(sender As Object, e As EventArgs) Handles btnChangePassword.Click
        Dim username As String = Session("email") ' Replace with the actual username (you may get it from your authentication system)
        Dim oldPassword As String = txtOldPassword.Text
        Dim newPassword As String = txtNewPassword.Text
        Dim confirmPassword As String = txtConfirmPassword.Text

        ' Validate old password and change the password if validation passes
        If ValidateOldPassword(username, oldPassword) AndAlso ValidateNewPassword(newPassword, confirmPassword) Then
            UpdatePasswordInDatabase(username, newPassword)
            ' Password change successful, you can redirect to another page or display a success message
        Else
            ClientScript.RegisterStartupScript(Me.GetType(), "SweetAlert", "swal('Error', 'New password and confirm password do not match', 'error');", True)
        End If
    End Sub

    ' Example function to validate the old password
    Private Function ValidateOldPassword(username As String, oldPassword As String) As Boolean

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        Dim bool As Boolean = False
        query = "SELECT COUNT(*) AS Count FROM useraccounts WHERE email = @Username AND password = @OldPassword"

        SQL.AddParam("@Username", Session("Email"))
        SQL.AddParam("@OldPassword", txtOldPassword.Text)

        SQL.ReadQuery(query)
        If SQL.SQLDR.Read Then
            If SQL.SQLDR("Count") > 0 Then
                bool = True
            Else
                bool = False
            End If
        End If
        Return bool

    End Function

    Private Function ValidateNewPassword(newPassword As String, confirmPassword As String) As Boolean

        Return newPassword = confirmPassword
    End Function

    Private Sub UpdatePasswordInDatabase(username As String, newPassword As String)

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String

        query = "UPDATE useraccounts SET password = @NewPassword WHERE email = @email"

        SQL.AddParam("@email", Session("email"))
        SQL.AddParam("@NewPassword", txtNewPassword.Text)
        SQL.ExecNonQuery(query)
       Dim script As String = "Swal.fire({
                                icon: 'success',
                                title: 'Update Successful',
                                text: 'Your profile has been updated successfully!',
                                showConfirmButton: false,
                                timer: 2000  // Close the alert after 2 seconds
                            });"

        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "SuccessAlert", script, True)

    End Sub

    Private Sub Customer_ChangePassword_Load(sender As Object, e As EventArgs) Handles Me.Load

    End Sub
End Class
