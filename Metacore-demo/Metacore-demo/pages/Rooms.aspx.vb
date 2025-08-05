Imports System.Web.Services
Imports System.Data.SqlClient
Public Class Rooms
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            GetHotelData()
        End If
    End Sub


    Public Class RoomObject
        Public Property ImageUpload As String
        Public Property HotelName As String

        Public Property PropertyType As String
        Public Property Facilities As String
        Public Property Meals As String
        Public Property RoomFacilities As String
        Public Property BedPreference As String
        Public Property Location As String
        Public Property Price As String
        Public Property Ratings As String
    End Class

    <WebMethod(EnableSession:=True)>
    Public Shared Function GetRooms(filter As String) As List(Of RoomObject)
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim rooms As New List(Of RoomObject)
        Dim query As String
        query = "SELECT * FROM tblRoom"
        'SQL.AddParam("RoomType", filter)
        SQL.ReadQuery(query)

        While SQL.SQLDR.Read
            Dim roomObject As New RoomObject()
            'roomObject.ID = SQL.SQLDR("ID").ToString()
            roomObject.ImageUpload = SQL.SQLDR("ImagePath").ToString()
            roomObject.HotelName = SQL.SQLDR("HotelName").ToString()
            roomObject.PropertyType = SQL.SQLDR("PropertyType").ToString()
            roomObject.Facilities = SQL.SQLDR("Facilities").ToString()
            roomObject.Meals = SQL.SQLDR("Meals").ToString()
            roomObject.RoomFacilities = SQL.SQLDR("RoomFacilities").ToString()
            roomObject.BedPreference = SQL.SQLDR("BedPreference").ToString()
            roomObject.Location = SQL.SQLDR("Location").ToString()
            roomObject.Price = CDec(SQL.SQLDR("Price").ToString)
            roomObject.Ratings = SQL.SQLDR("Ratings").ToString()

            rooms.Add(roomObject)
        End While

        Return rooms
    End Function

    Private Sub GetHotelData()

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT * FROM tblRoom"
        SQL.GetQuery(query)
        hotelRepeater.DataSource = SQL.SQLDS
        hotelRepeater.DataBind()



    End Sub

End Class