Imports System.Data.SqlClient

Public Class Loginpage
    Inherits System.Web.UI.Page

    Private WithEvents txtEmail As TextBox

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub
    Protected Sub btnLogin_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnLogin1.Click
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"

        Using con As New SqlConnection(connectionString)
            con.Open()

            Using cmdLogin As New SqlCommand("SELECT COUNT(*) FROM useraccounts WHERE email = @Email AND password = @Password", con)
                cmdLogin.Parameters.AddWithValue("@Email", txtUsername.Text)
                cmdLogin.Parameters.AddWithValue("@Password", txtPassword.Text)
                Dim count As Integer = CInt(cmdLogin.ExecuteScalar())

                If count > 0 Then

                    Session("LoggedInUser") = txtUsername.Text
                    Response.Redirect("admin_dashboard.aspx")
                Else

                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "InvalidLogin", "alert('Invalid login credentials.');", True)
                End If
            End Using
        End Using
    End Sub

    Protected Sub btnRegister_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnregister.Click
        Response.Redirect("Signup.aspx")
    End Sub
    Protected Sub btnforgotpass_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnForgotPassword.Click
        Response.Redirect("forgotpass.aspx")
    End Sub
    Protected Sub btnRegisterhotel_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnRegisterHotel.Click
        Response.Redirect("Hotel-Register.aspx")
    End Sub

    Protected Sub btnhome_Click(ByVal sender As Object, ByVal e As EventArgs) Handles Btnhomepage.Click
        Response.Redirect("Home.aspx")
    End Sub


End Class
