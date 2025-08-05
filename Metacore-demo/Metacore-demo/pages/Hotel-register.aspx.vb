Public Class Hotel_register
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub
    Protected Sub btnLogin_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnLogin.Click
        ' Handle the btnLogin click event
        ' Add your logic here

        ' Redirect to another page (change "TargetPage.aspx" to your desired page)
        Response.Redirect("Loginpage.aspx")
    End Sub

    Protected Sub btnForgotPassword_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnForgotPassword.Click
        ' Handle the btnForgotPassword click event
        ' Add your logic here

        ' Redirect to another page (change "TargetPage.aspx" to your desired page)
        Response.Redirect("Forgotpass.aspx")
    End Sub

    Protected Sub btnRegisterHotel_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnRegisterHotel.Click
        Response.Redirect("Hotel-Register.aspx")
    End Sub

    Protected Sub Btnhomepage_Click(ByVal sender As Object, ByVal e As EventArgs) Handles Btnhomepage.Click
        '
        Response.Redirect("Home.aspx")
    End Sub
End Class