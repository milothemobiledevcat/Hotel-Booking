Imports System.Data.SqlClient

Public Class Login_admin
    Inherits System.Web.UI.Page

    Private txtEmail As Object

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub btnLogin_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnLogin.Click
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"

        Using con As New SqlConnection(connectionString)
            con.Open()

            ' Check if the username and password are valid
            Using cmdLogin As New SqlCommand("SELECT COUNT(*) FROM demo_reg WHERE email = @Email AND password = @Password", con)
                cmdLogin.Parameters.AddWithValue("@Email", txtEmail.Text)
                cmdLogin.Parameters.AddWithValue("@Password", txtPassword.Text)

                Dim count As Integer = CInt(cmdLogin.ExecuteScalar())

                If count > 0 Then
                    ' Valid login credentials
                    ' You can redirect the user to a different page or perform other actions
                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "LoginSuccess", "alert('Login successful.'); window.location='Home.aspx';", True)
                Else
                    ' Invalid login credentials
                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "LoginFailed", "alert('Invalid email or password.');", True)
                End If
            End Using
        End Using
    End Sub
End Class
