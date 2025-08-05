Public Class Customer_Dashboard
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Not IsPostBack Then
            ' Check if the user is logged in
            If Session("email") IsNot Nothing Then
                lblUserName.Text = Session("email").ToString()
            Else
                Label1.Text = "Guest User"
            End If
        End If
    End Sub

    Protected Sub ExitSession(ByVal sender As Object, ByVal e As EventArgs)
        ' Add any session cleanup logic here
        Session.Clear() ' Clear session data
        Session.Abandon() ' Abandon the session
        Response.Redirect("loginpage.aspx") ' Redirect to loginpage.aspx
    End Sub

End Class