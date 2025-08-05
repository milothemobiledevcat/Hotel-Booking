Imports System.Data.SqlClient
Imports System.IO

Public Class Rooms_Info
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            PopulatePropertyTypeDropDown()
            PopulatefacilitiesDropDown()
            PopulatemealsDropDown()
            PopulateRoomFacilitiesDropDown()
            PopulatebedpreferenceDropDown()
            PopulatelocationDropDown()
            PopulatepriceDropDown()
            PopulateratingsDropDown()
            BindGridView()
        End If

    End Sub



    'hotel name


    'property type
    Private Sub PopulatePropertyTypeDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT TypeName FROM tblPropertyType"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("TypeName").ToString)
        End While

        ddlPropertyType.Items.Clear()
        ddlPropertyType.DataSource = list.ToArray
        ddlPropertyType.DataBind()

        ddlPropertyType.Items.Insert(0, New ListItem("Select Property Type :", ""))
    End Sub
    'properties
    Private Sub PopulatefacilitiesDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT FacilityName FROM tblfacilities"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("FacilityName").ToString)
        End While

        ddlfacilities.Items.Clear()
        ddlfacilities.DataSource = list.ToArray
        ddlfacilities.DataBind()

        ddlfacilities.Items.Insert(0, New ListItem("Select Facilities", ""))
    End Sub

    'meals

    Private Sub PopulatemealsDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT MealName FROM tblMeals"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("MealName").ToString)
        End While

        ddlMeals.Items.Clear()
        ddlMeals.DataSource = list.ToArray
        ddlMeals.DataBind()

        ddlMeals.Items.Insert(0, New ListItem("Select Meal Type: ", ""))
    End Sub

    'room facilities
    Private Sub PopulateRoomFacilitiesDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT RoomFacilityName FROM tblRoomfacilities"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("RoomFacilityName").ToString)
        End While

        ddlroomfacilities.Items.Clear()
        ddlroomfacilities.DataSource = list.ToArray
        ddlroomfacilities.DataBind()

        ddlroomfacilities.Items.Insert(0, New ListItem("Select Room Facilities", ""))
    End Sub


    'bed preference
    Private Sub PopulatebedpreferenceDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT BedTypeName FROM tblBedPreference"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("BedTypeName").ToString)
        End While

        ddlbedpreference.Items.Clear()
        ddlbedpreference.DataSource = list.ToArray
        ddlbedpreference.DataBind()

        ddlbedpreference.Items.Insert(0, New ListItem("Select Bed Type: ", ""))
    End Sub

    'location
    Private Sub PopulatelocationDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT city_name FROM tbllocation"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("city_name").ToString)
        End While

        ddlLocation.Items.Clear()
        ddlLocation.DataSource = list.ToArray
        ddlLocation.DataBind()

        ddlLocation.Items.Insert(0, New ListItem("Select Location: ", ""))
    End Sub
    'price
    Private Sub PopulatepriceDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT PricePerNight FROM tblHotelPrices"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("PricePerNight").ToString)
        End While

        ddlprice.Items.Clear()
        ddlprice.DataSource = list.ToArray
        ddlprice.DataBind()

        ddlprice.Items.Insert(0, New ListItem("Select Price: ", ""))
    End Sub

    'ratings
    Private Sub PopulateratingsDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT rating_id FROM tblRatings"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("rating_id").ToString)
        End While

        ddlratings.Items.Clear()
        ddlratings.DataSource = list.ToArray
        ddlratings.DataBind()

        ddlratings.Items.Insert(0, New ListItem("Select Ratings: ", ""))
    End Sub


    Protected Sub btnSave_Click(sender As Object, e As EventArgs) Handles btnSave.Click
        Dim HotelName As String = txtHotelName.Text
        Dim propertyType As String = ddlPropertyType.SelectedValue
        Dim facilities As String = ddlfacilities.SelectedValue
        Dim meals As String = ddlMeals.SelectedValue
        Dim roomFacilities As String = ddlroomfacilities.SelectedValue
        Dim bedPreference As String = ddlbedpreference.SelectedValue
        Dim location As String = ddlLocation.SelectedValue
        Dim price As String = ddlprice.SelectedValue
        Dim ratings As String = ddlratings.SelectedValue

        ' Get the image as a byte array
        Dim ImageBytes As Byte() = ConvertImageToBytes(upfileUpload.PostedFile.InputStream)

        ' Your connection string to the SQL Server database
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"

        ' SQL query to insert data into tblroom
        Dim query As String = "INSERT INTO tblRoom (ImagePath, HotelName, PropertyType, Facilities, Meals, RoomFacilities, BedPreference, Location, Price, Ratings) " &
                          "VALUES (@ImagePath, @HotelName, @PropertyType, @Facilities, @Meals, @RoomFacilities, @BedPreference, @Location, @Price, @Ratings)"

        ' Establish a connection to the database
        Using connection As New SqlConnection(connectionString)
            ' Open the connection
            connection.Open()

            ' Create a command with the SQL query and connection
            Using command As New SqlCommand(query, connection)

                ' Update the @ImagePath parameter value to the byte array
                command.Parameters.AddWithValue("@ImagePath", ImageBytes)
                command.Parameters.AddWithValue("@HotelName", HotelName)
                command.Parameters.AddWithValue("@PropertyType", propertyType)
                command.Parameters.AddWithValue("@Facilities", facilities)
                command.Parameters.AddWithValue("@Meals", meals)
                command.Parameters.AddWithValue("@RoomFacilities", roomFacilities)
                command.Parameters.AddWithValue("@BedPreference", bedPreference)
                command.Parameters.AddWithValue("@Location", location)
                command.Parameters.AddWithValue("@Price", price)
                command.Parameters.AddWithValue("@Ratings", ratings)

                ' Execute the SQL command
                command.ExecuteNonQuery()
            End Using
        End Using

        ' Optionally, you can redirect the user to another page after saving
        ' Response.Redirect("YourSuccessPage.aspx")
    End Sub

    ' Function to convert an image to a byte array
    Private Function ConvertImageToBytes(stream As Stream) As Byte()
        Using memoryStream As New MemoryStream()
            ' Copy the image stream to the memory stream
            stream.CopyTo(memoryStream)
            ' Get the byte array representing the image
            Return memoryStream.ToArray()
        End Using
    End Function
    Private Sub BindGridView()
        ' Specify your connection string
        Dim connectionString As String = "Data Source=DESKTOP-3GJ6H93;Initial Catalog=demoproject;Integrated Security=True"

        ' SQL query to retrieve data from the database
        Dim query As String = "SELECT HotelID, HotelName, Location FROM tblRoom"

        ' Create a SqlConnection and a SqlCommand
        Using connection As New SqlConnection(connectionString)
            Using command As New SqlCommand(query, connection)
                ' Open the connection
                connection.Open()

                ' Execute the query and retrieve data into a SqlDataReader
                Dim reader As SqlDataReader = command.ExecuteReader()

                ' Bind the data to the GridView
                roomInfo.DataSource = reader
                roomInfo.DataBind()

                ' Close the SqlDataReader and the connection
                reader.Close()
                connection.Close()
            End Using
        End Using
    End Sub

    Protected Sub View_Click(ByVal sender As Object, ByVal e As EventArgs)
        ' Your code to handle the View button click event goes here

        ' For demonstration purposes, we'll show a simple alert using JavaScript
        Dim script As String = "<script type='text/javascript'>$(document).ready(function () { $('#AddhotelModal').modal('show'); });</script>"

        ' Register the script with the ScriptManager
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "ShowModal", script, False)
    End Sub


End Class