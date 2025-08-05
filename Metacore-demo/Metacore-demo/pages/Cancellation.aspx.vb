Public Class Cancellation
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' No specific action needed on page load
    End Sub

    Public Function GetCancellationData() As List(Of CancellationInfo)
        ' Hardcoded sample cancellation data for demonstration
        Dim cancellationData As New List(Of CancellationInfo)()

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 1,
            .CustomerName = "John Doe",
            .HotelName = "Sample Hotel",
            .CancellationDate = DateTime.Now.AddHours(-2)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 2,
            .CustomerName = "Jane Doe",
            .HotelName = "Another Hotel",
            .CancellationDate = DateTime.Now.AddHours(-1)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 3,
            .CustomerName = "Bob Smith",
            .HotelName = "Ocean View Resort",
            .CancellationDate = DateTime.Now.AddHours(-3)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 4,
            .CustomerName = "Alice Johnson",
            .HotelName = "Cityscape Inn",
            .CancellationDate = DateTime.Now.AddHours(-4)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 5,
            .CustomerName = "David Brown",
            .HotelName = "Mountain Retreat",
            .CancellationDate = DateTime.Now.AddHours(-5)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 6,
            .CustomerName = "Emily White",
            .HotelName = "Sunny Meadows Lodge",
            .CancellationDate = DateTime.Now.AddHours(-6)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 7,
            .CustomerName = "Michael Green",
            .HotelName = "Riverside Inn",
            .CancellationDate = DateTime.Now.AddHours(-7)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 8,
            .CustomerName = "Sophia Davis",
            .HotelName = "Lakeside Resort",
            .CancellationDate = DateTime.Now.AddHours(-8)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 9,
            .CustomerName = "William Turner",
            .HotelName = "Palm Oasis Hotel",
            .CancellationDate = DateTime.Now.AddHours(-9)
        })

        cancellationData.Add(New CancellationInfo() With {
            .BookingId = 10,
            .CustomerName = "Olivia Moore",
            .HotelName = "Harbor View Inn",
            .CancellationDate = DateTime.Now.AddHours(-10)
        })

        Return cancellationData
    End Function


End Class

Public Class CancellationInfo
    Public Property BookingId As Integer
    Public Property CustomerName As String
    Public Property HotelName As String
    Public Property CancellationDate As DateTime
End Class
