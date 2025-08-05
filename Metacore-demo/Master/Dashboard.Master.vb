Public Class Dashboard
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

    ' Add any other methods or event handlers as needed

End Class