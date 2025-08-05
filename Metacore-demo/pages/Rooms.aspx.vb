Imports System.Web.Services
Imports System.Data.SqlClient

Public Class Rooms
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Session("email") IsNot Nothing AndAlso Not String.IsNullOrEmpty(Session("email").ToString()) Then
                lbluser.Text = "Welcome, " & Session("email").ToString()

                GetHotelData("BedPreference", "")
                GetHotelData("PropertyType", "")
                GetHotelData("Meals", "")
                GetHotelData("Roomfacilities", "")
                PopulateRoomDropdown()
                PopulatepropertyType()
                PopulateMealsdropdown()
                PopulateRoomFacilities()

                btnLogout.Visible = True
            Else
                btnLogout.Visible = False
            End If
        End If
        GetHotelData("BedPreference", "")
                GetHotelData("PropertyType", "")
                GetHotelData("Meals", "")
                GetHotelData("Roomfacilities", "")
                PopulateRoomDropdown()
                PopulatepropertyType()
                PopulateMealsdropdown()
                PopulateRoomFacilities()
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

    '<WebMethod(EnableSession:=True)>
    'Public Shared Function GetRooms(filter As String) As List(Of RoomObject)
    '    Dim SQL As New SQLManager
    '    SQL.SetDatabase("demoproject")
    '    Dim rooms As New List(Of RoomObject)
    '    Dim query As String
    '    query = "SELECT * FROM tblRoom WHERE Availability = 'Room Available'"
    '    'SQL.AddParam("RoomType", filter)
    '    SQL.ReadQuery(query)

    '    While SQL.SQLDR.Read
    '        Dim roomObject As New RoomObject()
    '        'roomObject.ID = SQL.SQLDR("ID").ToString()
    '        roomObject.ImageUpload = SQL.SQLDR("ImagePath").ToString()
    '        roomObject.HotelName = SQL.SQLDR("HotelName").ToString()
    '        roomObject.PropertyType = SQL.SQLDR("PropertyType").ToString()
    '        roomObject.Facilities = SQL.SQLDR("Facilities").ToString()
    '        roomObject.Meals = SQL.SQLDR("Meals").ToString()
    '        roomObject.RoomFacilities = SQL.SQLDR("RoomFacilities").ToString()
    '        roomObject.BedPreference = SQL.SQLDR("BedPreference").ToString()
    '        roomObject.Location = SQL.SQLDR("Location").ToString()
    '        roomObject.Price = CDec(SQL.SQLDR("Price").ToString)
    '        roomObject.Ratings = SQL.SQLDR("Ratings").ToString()

    '        rooms.Add(roomObject)
    '    End While

    '    Return rooms
    'End Function

    Private Sub GetHotelData(FilterCategory As String, value As String)

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = $"SELECT * FROM tblRoom WHERE Availability = 'Room Available' AND  {FilterCategory} LIKE '%{value}%'"
        SQL.GetQuery(query)
        hotelRepeater.DataSource = SQL.SQLDS
        hotelRepeater.DataBind()

    End Sub

    Private Sub PopulateRoomDropdown()

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")

        Dim query As String = "SELECT BedTypeName FROM tblBedPreference order by BedTypeName asc"

        SQL.ReadQuery(query)
        If SQL.SQLDR.Read Then
            chkBedPreference.DataSource = SQL.SQLDR
            chkBedPreference.DataTextField = "BedTypeName"
            chkBedPreference.DataBind()

        End If
    End Sub

    Private Sub PopulatepropertyType()

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String = "SELECT TypeName FROM tblPropertyType order by TypeName asc"

        SQL.ReadQuery(query)

        If SQL.SQLDR.Read Then
            chkPropertyType.DataSource = SQL.SQLDR
            chkPropertyType.DataTextField = "TypeName"
            chkPropertyType.DataBind()
        End If

    End Sub

    Private Sub PopulateMealsdropdown()

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String = "SELECT MealName FROM tblMeals order by MealName asc"

        SQL.ReadQuery(query)
        If SQL.SQLDR.Read Then

            chkMeals.DataSource = SQL.SQLDR
            chkMeals.DataTextField = "MealName"
            chkMeals.DataBind()

        End If

    End Sub

    Private Sub PopulateRoomFacilities()

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String = "SELECT RoomFacilityName FROM tblRoomFacilities order by RoomFacilityName asc"

        SQL.ReadQuery(query)

        If SQL.SQLDR.Read Then
            chkRoomFacilities.DataSource = SQL.SQLDR
            chkRoomFacilities.DataTextField = "RoomFacilityName"
            chkRoomFacilities.DataBind()

        End If

    End Sub

    Private Sub chkBedPreference_SelectedIndexChanged(sender As Object, e As EventArgs) Handles chkBedPreference.SelectedIndexChanged
        GetHotelData("BedPreference", chkBedPreference.SelectedValue)
    End Sub

    Private Sub chkPropertyType_SelectedIndexChanged(sender As Object, e As EventArgs) Handles chkPropertyType.SelectedIndexChanged
        GetHotelData("PropertyType", chkPropertyType.SelectedValue)
    End Sub

    Private Sub chkMeals_SelectedIndexChanged(sender As Object, e As EventArgs) Handles chkMeals.SelectedIndexChanged
        GetHotelData("Meals", chkMeals.SelectedValue)
    End Sub

    Private Sub chkRoomFacilities_SelectedIndexChanged(sender As Object, e As EventArgs) Handles chkRoomFacilities.SelectedIndexChanged
        GetHotelData("Roomfacilities", chkRoomFacilities.SelectedValue)
    End Sub


    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        ' Your logout logic here, if needed

        ' Abandon the session
        Session.Abandon()

        ' Redirect to a login page or any other page after logout
        Response.Redirect("Home.aspx")
    End Sub

End Class