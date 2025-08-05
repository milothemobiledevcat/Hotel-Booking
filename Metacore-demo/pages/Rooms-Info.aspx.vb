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
            BindGridView("Active")
            PopulateStatusDropDown()
        End If

    End Sub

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

        ddlUpdatePropertyType.Items.Clear()
        ddlUpdatePropertyType.DataSource = list.ToArray
        ddlUpdatePropertyType.DataBind()

        ddlUpdatePropertyType.Items.Insert(0, New ListItem("Select Property Type :", ""))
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

        ddlUpdatefacilities.Items.Clear()
        ddlUpdatefacilities.DataSource = list.ToArray
        ddlUpdatefacilities.DataBind()

        ddlfacilities.Items.Insert(0, New ListItem("Select Facilities", ""))
        ddlUpdatefacilities.Items.Insert(0, New ListItem("Select Facilities", ""))
    End Sub


    Private Sub PopulateStatusDropDown()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String
        query = "SELECT Status FROM tblStatus"
        SQL.ReadQuery(query)

        Dim list As New List(Of String)

        While SQL.SQLDR.Read
            list.Add(SQL.SQLDR("Status").ToString)
        End While



        ddlUpdateStatus.Items.Clear()
        ddlUpdateStatus.DataSource = list.ToArray
        ddlUpdateStatus.DataBind()

        ddlUpdateStatus.Items.Insert(0, New ListItem("Select Status: ", ""))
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

        ddlUpdateMeals.Items.Clear()
        ddlUpdateMeals.DataSource = list.ToArray
        ddlUpdateMeals.DataBind()

        ddlUpdateMeals.Items.Insert(0, New ListItem("Select Meal Type: ", ""))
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

        ddlUpdateRoomFacilities.Items.Clear()
        ddlUpdateRoomFacilities.DataSource = list.ToArray
        ddlUpdateRoomFacilities.DataBind()

        ddlUpdateRoomFacilities.Items.Insert(0, New ListItem("Select Room Facilities", ""))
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

        ddlUpdateBedPreference.Items.Clear()
        ddlUpdateBedPreference.DataSource = list.ToArray
        ddlUpdateBedPreference.DataBind()

        ddlUpdateBedPreference.Items.Insert(0, New ListItem("Select Bed Type: ", ""))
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

        ddlUpdatelocation.Items.Clear()
        ddlUpdatelocation.DataSource = list.ToArray
        ddlUpdatelocation.DataBind()

        ddlUpdatelocation.Items.Insert(0, New ListItem("Select Location: ", ""))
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

        ddlUpdatePrice.Items.Clear()
        ddlUpdatePrice.DataSource = list.ToArray
        ddlUpdatePrice.DataBind()

        ddlUpdatePrice.Items.Insert(0, New ListItem("Select Price: ", ""))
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

        ddlUpdateRatings.Items.Clear()
        ddlUpdateRatings.DataSource = list.ToArray
        ddlUpdateRatings.DataBind()

        ddlUpdateRatings.Items.Insert(0, New ListItem("Select Ratings: ", ""))
        ddlratings.Items.Insert(0, New ListItem("Select Ratings: ", ""))
    End Sub


    Protected Sub btnSave_Click(sender As Object, e As EventArgs) Handles btnSave.Click
        Try
            Dim ImageBytes As Byte() = ConvertImageToBytes(upfileUpload.PostedFile.InputStream)

            Dim SQL As New SQLManager
            SQL.SetDatabase("demoproject")

            Dim query As String = "INSERT INTO tblRoom (ImagePath, HotelName, PropertyType, Facilities, Meals, RoomFacilities, BedPreference, Location, Price, Ratings, Availability, Status) " &
                      "VALUES (@ImagePath, @HotelName, @PropertyType, @Facilities, @Meals, @RoomFacilities, @BedPreference, @Location, @Price, @Ratings, @Availability, @Status)"
            ' Add parameters
            SQL.AddParam("@ImagePath", ImageBytes, SqlDbType.VarBinary)
            SQL.AddParam("@HotelName", txtHotelName.Text)
            SQL.AddParam("@PropertyType", ddlPropertyType.SelectedValue)
            SQL.AddParam("@Facilities", ddlfacilities.SelectedValue)
            SQL.AddParam("@Meals", ddlMeals.SelectedValue)
            SQL.AddParam("@RoomFacilities", ddlroomfacilities.SelectedValue)
            SQL.AddParam("@BedPreference", ddlbedpreference.SelectedValue)
            SQL.AddParam("@Location", ddlLocation.SelectedValue)
            SQL.AddParam("@Price", ddlprice.SelectedValue)
            SQL.AddParam("@Ratings", ddlratings.SelectedValue)
            SQL.AddParam("@Availability", "Room Available")
            SQL.AddParam("@Status", "Active")

            ' Execute the query
            Dim affectedRows As Integer = SQL.ExecNonQuery(query)

            If affectedRows > 0 Then
                ScriptManager.RegisterStartupScript(Me, Me.GetType(), "AddHotelSuccess", "Swal.fire({ title: 'Success', text: 'Room Successfully Added.', icon: 'success' }).then(() => window.location.href = window.location.href);", True)
                'Response.Redirect(Request.RawUrl)
            Else
                ' Display an alert if the query did not affect any rows (no update occurred)
                ClientScript.RegisterStartupScript(Me.GetType(), "NoRowsAffected", "Swal.fire({ title: 'Warning', text: 'No rows were affected. Please check your input and try again.', icon: 'warning' });", True)
            End If
        Catch ex As Exception
            ' Display error alert using ClientScript
            ClientScript.RegisterStartupScript(Me.GetType(), "SaveError", "Swal.fire({ title: 'Error', text: 'An error occurred while saving the room. Please try again later.', icon: 'error' });", True)
        End Try
    End Sub



    Private Function ConvertImageToBytes(stream As Stream) As Byte()
        Using memoryStream As New MemoryStream()

            stream.CopyTo(memoryStream)

            Return memoryStream.ToArray()
        End Using
    End Function

    Protected Sub ddlStatus_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
        ' Get the selected status from the DropDownList
        Dim selectedStatus As String = ddlStatus.SelectedValue

        ' Bind the GridView with the selected status
        BindGridView(selectedStatus)
    End Sub

    Private Sub BindGridView(status As String)
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String

        ' Update the query to include a condition for the Status column based on the parameter
        query = "SELECT HotelID, HotelName, Location, Availability FROM tblRoom WHERE Status = @Status"

        ' Add parameter to the SQL query to prevent SQL injection
        SQL.AddParam("@Status", status)

        SQL.ReadQuery(query)
        gvroomInfo.DataSource = SQL.SQLDR
        gvroomInfo.DataBind()
    End Sub


    Private Sub roomInfo_RowDataBound(sender As Object, e As GridViewRowEventArgs) Handles gvroomInfo.RowDataBound
        If e.Row.RowType = DataControlRowType.DataRow Then
            ' Assuming "Availability" column is in the third position (index 2), adjust accordingly
            Dim availability As String = DataBinder.Eval(e.Row.DataItem, "Availability").ToString()

            ' Find the cell in the "Availability" column
            Dim availabilityCell As TableCell = e.Row.Cells(3)

            ' Set text color and design based on availability status
            If String.Equals(availability, "Room Available", StringComparison.OrdinalIgnoreCase) Then
                availabilityCell.ForeColor = System.Drawing.Color.Green
                availabilityCell.Font.Bold = True
            ElseIf String.Equals(availability, "Room Occupied", StringComparison.OrdinalIgnoreCase) Then
                availabilityCell.ForeColor = System.Drawing.Color.Red
                availabilityCell.Font.Bold = True
            ElseIf String.Equals(availability, "Room Reserved", StringComparison.OrdinalIgnoreCase) Then
                ' Add the condition for "Room Reserved"
                availabilityCell.ForeColor = System.Drawing.Color.Blue
                availabilityCell.Font.Bold = True
            End If
        End If
    End Sub





    Protected Sub View_Update(ByVal sender As Object, ByVal e As EventArgs)
        Dim rowindex As Integer = -1
        If TypeOf sender Is Control Then
            Dim container As Control = DirectCast(sender, Control).NamingContainer
            If TypeOf container Is GridViewRow Then
                rowindex = DirectCast(container, GridViewRow).RowIndex
            End If
        End If

        If rowindex >= 0 AndAlso rowindex < gvroomInfo.Rows.Count Then
            Dim HotelID As Integer
            If Integer.TryParse(gvroomInfo.Rows(rowindex).Cells(0).Text, HotelID) Then
                Session("SelectedHotelID") = HotelID ' Store the HotelID in a session variable

                Dim SQL As New SQLManager
                SQL.SetDatabase("demoproject")

                Dim query As String = "SELECT Availability,HotelName, PropertyType, Facilities, Meals, RoomFacilities, BedPreference, Location, Price, Ratings FROM tblRoom WHERE HotelID = @HotelID"

                Try

                    SQL.AddParam("@HotelID", HotelID)

                    SQL.ReadQuery(query)
                    ' Check if there's data
                    If SQL.SQLDR.Read Then
                        ' Populate the fields in the UpdateHotelModal with the fetched 
                        ddlUpdateStatus.SelectedValue = SQL.SQLDR("Availability").ToString()
                        txtUpdateHotelname.Text = SQL.SQLDR("HotelName").ToString()
                        ddlUpdatePropertyType.SelectedValue = SQL.SQLDR("PropertyType").ToString()
                        ddlUpdatefacilities.SelectedValue = SQL.SQLDR("Facilities").ToString()
                        ddlUpdateMeals.SelectedValue = SQL.SQLDR("Meals").ToString()
                        ddlUpdateRoomFacilities.SelectedValue = SQL.SQLDR("RoomFacilities").ToString()
                        ddlUpdateBedPreference.SelectedValue = SQL.SQLDR("BedPreference").ToString()
                        ddlUpdatelocation.SelectedValue = SQL.SQLDR("Location").ToString()
                        ddlUpdatePrice.SelectedValue = SQL.SQLDR("Price").ToString()
                        ddlUpdateRatings.SelectedValue = SQL.SQLDR("Ratings").ToString()

                        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "ShowUpdateModal", "$('#UpdateHotelModal').modal('show');", True)
                    Else
                        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "NoData", "alert('No data found for the selected HotelID.');", True)
                    End If

                Catch ex As Exception
                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "DbError", $"alert('Error: {ex.Message}');", True)
                End Try
            Else
                ScriptManager.RegisterStartupScript(Me, Me.GetType(), "script", "alert('Invalid HotelID');", True)
            End If
        Else
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "script", "alert('Invalid RowIndex');", True)
        End If
    End Sub




    Protected Sub View_Click(ByVal sender As Object, ByVal e As EventArgs)
        ' Get the index of the GridView row
        Dim rowindex As Integer = -1
        If TypeOf sender Is Control Then
            Dim container As Control = DirectCast(sender, Control).NamingContainer
            If TypeOf container Is GridViewRow Then
                rowindex = DirectCast(container, GridViewRow).RowIndex
            End If
        End If

        ' Check if the rowindex is valid
        If rowindex >= 0 AndAlso rowindex < gvroomInfo.Rows.Count Then
            ' Try to convert the HotelID from the GridView cell
            Dim HotelID As Integer
            If Integer.TryParse(gvroomInfo.Rows(rowindex).Cells(0).Text, HotelID) Then
                ' Fetch the data for the selected record from the database

                Dim SQL As New SQLManager
                SQL.SetDatabase("demoproject")
                Dim query As String = "SELECT * FROM tblRoom WHERE HotelID = @HotelID"


                Try

                    SQL.AddParam("@HotelID", HotelID)

                    SQL.ReadQuery(query)
                    ' Check if there's data
                    If SQL.SQLDR.Read Then
                        ' Display the data in an alert box (you can modify this to show in a modal)
                        Dim script As String = String.Format("Swal.fire({{
                        title: 'Hotel Information',
                        html: '<div style=""text-align: left;"">HotelID: {0}<br>HotelName: {1}<br>PropertyType: {2}<br>Facilities: {3}<br>Meals: {4}<br>RoomFacilities: {5}<br>BedPreference: {6}<br>Location: {7}<br>Price: {8}<br>Ratings: {9}</div>',
                        icon: 'info',
                        confirmButtonText: 'OK'}});",
                          HotelID,
                          SQL.SQLDR("HotelName"),
                          SQL.SQLDR("PropertyType"),
                          SQL.SQLDR("Facilities"),
                          SQL.SQLDR("Meals"),
                          SQL.SQLDR("RoomFacilities"),
                          SQL.SQLDR("BedPreference"),
                          SQL.SQLDR("Location"),
                          SQL.SQLDR("Price"),
                          SQL.SQLDR("Ratings"))

                        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "ShowData", script, True)

                    Else
                        ' No data found for the given HotelID
                        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "NoData", "alert('No data found for the selected HotelID.');", True)
                    End If
                Catch ex As Exception
                    ' Handle database connection or query execution errors
                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "DbError", $"alert('Error: {ex.Message}');", True)
                End Try
            Else
                ' Handle the case where conversion fails
                ScriptManager.RegisterStartupScript(Me, Me.GetType(), "script", "alert('Invalid HotelID');", True)
            End If
        Else
            ' Handle the case where the rowindex is invalid
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "script", "alert('Invalid RowIndex');", True)
        End If
    End Sub


    Protected Sub View_Delete(sender As Object, e As EventArgs)
        ' Get the index of the GridView row
        Dim rowindex As Integer = -1
        If TypeOf sender Is Control Then
            Dim container As Control = DirectCast(sender, Control).NamingContainer
            If TypeOf container Is GridViewRow Then
                rowindex = DirectCast(container, GridViewRow).RowIndex
            End If
        End If

        ' Check if the rowindex is valid
        If rowindex >= 0 AndAlso rowindex < gvroomInfo.Rows.Count Then
            ' Try to convert the HotelID from the GridView cell
            Dim HotelID As Integer
            If Integer.TryParse(gvroomInfo.Rows(rowindex).Cells(0).Text, HotelID) Then
                ' Delete the row from the database
                Dim SQL As New SQLManager
                SQL.SetDatabase("demoproject")
                Dim query As String

                ' Assuming HotelID is a parameter for the DELETE query
                query = "UPDATE tblRoom SET Status = 'Inactive'WHERE HotelID = @HotelID;
"
                SQL.AddParam("@HotelID", HotelID)

                ' Execute the non-query
                If SQL.ExecNonQuery(query) Then
                    ' Non-query execution successful, show SweetAlert
                    ClientScript.RegisterStartupScript(Me.GetType(), "confirmDelete", "confirmDelete();", True)

                Else
                    ' Non-query execution failed, you can handle it as needed
                End If
            End If
        End If
    End Sub



    Private Sub LoadData()

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String

        query = "SELECT * FROM tblroom"
        SQL.ReadQuery(query)
        If SQL.SQLDR.Read Then
            gvroomInfo.DataSource = SQL.SQLDR
            gvroomInfo.DataBind()
        End If
    End Sub



    Protected Sub AddHotel_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim script As String = "<script type='text/javascript'>$(document).ready(function () { $('#AddhotelModal').modal('show'); });</script>"

        ' Register the script with the ScriptManager
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "ShowModal", script, False)
    End Sub

    Protected Sub Updatehotel_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim HotelID As Integer

        ' Retrieve HotelID from session variable
        If Session("SelectedHotelID") IsNot Nothing AndAlso Integer.TryParse(Session("SelectedHotelID").ToString(), HotelID) Then
            ' Retrieve updated values from form controls
            Dim updatedAvailability As String = ddlUpdateStatus.SelectedValue
            Dim updatedHotelName As String = txtUpdateHotelname.Text
            Dim updatedPropertyType As String = ddlUpdatePropertyType.SelectedValue
            Dim updatedFacilities As String = ddlUpdatefacilities.SelectedValue
            Dim updatedMeals As String = ddlUpdateMeals.SelectedValue
            Dim updatedRoomFacilities As String = ddlUpdateRoomFacilities.SelectedValue
            Dim updatedBedPreference As String = ddlUpdateBedPreference.SelectedValue
            Dim updatedLocation As String = ddlUpdatelocation.SelectedValue
            Dim updatedPrice As String = ddlUpdatePrice.SelectedValue
            Dim updatedRatings As String = ddlUpdateRatings.SelectedValue


            Dim SQL As New SQLManager
            SQL.SetDatabase("demoproject")
            Dim query As String = "UPDATE tblRoom SET Availability = @Availability, HotelName = @HotelName, PropertyType = @PropertyType, Facilities = @Facilities, Meals = @Meals, RoomFacilities = @RoomFacilities, BedPreference = @BedPreference, Location = @Location, Price = @Price, Ratings = @Ratings WHERE HotelID = @HotelID"
            Try

                SQL.AddParam("@HotelID", HotelID)
                SQL.AddParam("@Availability", updatedAvailability)
                SQL.AddParam("@HotelName", updatedHotelName)
                SQL.AddParam("@PropertyType", updatedPropertyType)
                SQL.AddParam("@Facilities", updatedFacilities)
                SQL.AddParam("@Meals", updatedMeals)
                SQL.AddParam("@RoomFacilities", updatedRoomFacilities)
                SQL.AddParam("@BedPreference", updatedBedPreference)
                SQL.AddParam("@Location", updatedLocation)
                SQL.AddParam("@Price", updatedPrice)
                SQL.AddParam("@Ratings", updatedRatings)

                ' Execute the update query
                Dim rowsAffected As Integer = SQL.ExecNonQuery(query)

                ' Check if the update was successful
                If rowsAffected > 0 Then
                    ' Display a success message or perform any other post-update actions
                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "UpdateSuccess", "Swal.fire('Success', 'Update successful.', 'success').then(() => window.location.href = window.location.href);", True)


                Else
                    ' Display a message if no rows were affected (possibly the record with the specified HotelID was not found)
                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "NoUpdate", "Swal.fire('Error', 'Update failed. No matching record found.', 'error');", True)
                End If

            Catch ex As Exception
                ' Handle database update error
                ScriptManager.RegisterStartupScript(Me, Me.GetType(), "DbError", $"Swal.fire('Error', 'Database Error: {ex.Message}', 'error');", True)

            End Try
        Else
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "InvalidHotelID", "Swal.fire('Error', 'Invalid or missing HotelID.', 'error');", True)
        End If
    End Sub

End Class