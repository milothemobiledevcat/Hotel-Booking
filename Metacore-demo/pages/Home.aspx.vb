Imports System.Data.SqlClient

Public Class Home2
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Check if the user is logged in
            If Session("email") IsNot Nothing AndAlso Not String.IsNullOrEmpty(Session("email").ToString()) Then
                ' Display the logged-in user's email or other information
                lblWelcome.Text = "Welcome, " & Session("email").ToString()
            Else
                ' User is not logged in, you can choose to handle it differently or display a message
                ' For example, you can set a default welcome message for non-logged-in users
                lblWelcome.Text = "Welcome, Guest"
                ' You may also choose not to set any message and allow the page content to be visible to everyone
            End If
        End If
    End Sub
End Class
