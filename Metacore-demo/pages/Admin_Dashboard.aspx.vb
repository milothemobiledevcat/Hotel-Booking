Imports System.Data.SqlClient

Partial Class Admin_Dashboard
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Call the function to load data into the GridView
            LoadData()
        End If
    End Sub

    Private Sub LoadData()
        ' Define your connection string
        Dim connectionString As String = "Data Source=DESKTOP-SSJ1G2N;Initial Catalog=demoproject;Integrated Security=True"

        ' Write your SQL query to retrieve data
        Dim query As String = "SELECT HotelID, HotelName, Location, Availability FROM tblRoom"

        ' Create a SqlConnection and a SqlDataAdapter
        Using connection As New SqlConnection(connectionString)
            Using adapter As New SqlDataAdapter(query, connection)
                ' Create a DataSet to store the data
                Dim dataSet As New DataSet()

                ' Fill the DataSet with data from the database
                adapter.Fill(dataSet)

                ' Check if there are any rows in the DataSet
                If dataSet.Tables(0).Rows.Count > 0 Then
                    ' Bind the DataSet to the GridView
                    GridView1.DataSource = dataSet
                    GridView1.DataBind()
                Else
                    ' If no data is found, you can display a message or take appropriate action
                    GridView1.EmptyDataText = "No data found."
                    GridView1.DataBind()
                End If
            End Using
        End Using
    End Sub
End Class
