Imports System.Collections.Generic

Public Class Reservation
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Add dummy data to the repeater
            Dim reservations As New List(Of ReservationData)()
            reservations.Add(New ReservationData(1, "John Doe", "john.doe@example.com", "2024-01-15", "2024-01-18", "Double"))
            reservations.Add(New ReservationData(2, "Jane Smith", "jane.smith@example.com", "2024-02-01", "2024-02-05", "Single"))
            reservations.Add(New ReservationData(3, "Bob Johnson", "bob.johnson@example.com", "2024-03-10", "2024-03-15", "Suite"))
            ' Add more dummy data as needed

            ReservationRepeater.DataSource = reservations
            ReservationRepeater.DataBind()
        End If
    End Sub

    Public Class ReservationData
        Public Property ID As Integer
        Public Property FullName As String
        Public Property Email As String
        Public Property CheckInDate As String
        Public Property CheckOutDate As String
        Public Property RoomType As String

        Public Sub New(id As Integer, fullName As String, email As String, checkInDate As String, checkOutDate As String, roomType As String)
            Me.ID = id
            Me.FullName = fullName
            Me.Email = email
            Me.CheckInDate = checkInDate
            Me.CheckOutDate = checkOutDate
            Me.RoomType = roomType
        End Sub
    End Class
End Class
