Imports System.Data.SqlClient

Public Class Signup
    Inherits System.Web.UI.Page

    Private Sub Signup_Load(sender As Object, e As EventArgs) Handles Me.Load
        'If Session("SessionExists") = False Then
        '    Response.Redirect("Login.aspx")
        'Else
        '    If Not IsPostBack Then

        '    End If
        'End If

        If Not IsPostBack Then
            Initialize()
        End If

    End Sub

    Public Sub Initialize()

        ddlRegion.Items.Clear()
        ddlRegion.DataSource = LoadtblAddress_Region().ToArray
        ddlRegion.DataBind()
        ddlRegion.Items.Insert(0, New ListItem("--Select Region--", "0"))

        ddlProvince.Items.Clear()
        ddlProvince.Items.Add("--Select Province--")

        ddlCity.Items.Clear()
        ddlCity.Items.Add("--Select City/Municipality--")
        ddlBarangay.Items.Clear()
        ddlBarangay.Items.Add("--Select Barangay--")

    End Sub

    Protected Sub btnSignUp_Click(ByVal sender As Object, ByVal e As EventArgs) Handles BtnSignup.Click

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String

        query = "SELECT * FROM useraccounts WHERE email = @Email"
        SQL.AddParam("@Email", txtEmailAddress.Text)
        SQL.ReadQuery(query)

        If SQL.SQLDR.Read Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "EmailExists", "alert('Email already exists.');", True)
            Return
        End If

        query = $"INSERT INTO useraccounts (fname, lname, bday, gender, email, phone, region, province, city, barangay, address, zip, password, cp) 
        VALUES (@FirstName, @LastName, @DOB, @Gender, @Email, @PhoneNumber, @Region, @Province, @City, @Barangay, @Address, @ZIP, @Password, @ConfirmPassword)"
        SQL.AddParam("@FirstName", txtFirstName.Text)
        SQL.AddParam("@LastName", txtLastName.Text)
        SQL.AddParam("@DOB", txtDOB.Text)
        SQL.AddParam("@Gender", "Male")
        SQL.AddParam("@Email", txtEmailAddress.Text)
        SQL.AddParam("@PhoneNumber", txtPhoneNumber.Text)
        SQL.AddParam("@Region", ddlRegion.Text)
        SQL.AddParam("@Province", ddlProvince.Text)
        SQL.AddParam("@City", ddlCity.Text)
        SQL.AddParam("@Barangay", ddlBarangay.Text)
        SQL.AddParam("@Address", txtAddress.Text)
        SQL.AddParam("@ZIP", txtZIP.Text)
        SQL.AddParam("@Password", txtPassword.Text)
        SQL.AddParam("@ConfirmPassword", txtConfirmPassword.Text)

        SQL.ExecNonQuery(query)
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "RegistrationSuccess", "alert('Registration successful.'); window.location='Loginpage.aspx';", True)


    End Sub
    Protected Sub btnLogin_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnLogin.Click
        Response.Redirect("Loginpage.aspx")
    End Sub

    Protected Sub btnForgotPassword_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnForgotPassword.Click
        Response.Redirect("Forgotpass.aspx")
    End Sub

    Protected Sub btnRegisterHotel_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnRegisterHotel.Click
        Response.Redirect("Hotel-Register.aspx")
    End Sub

    Protected Sub Btnhomepage_Click(ByVal sender As Object, ByVal e As EventArgs) Handles Btnhomepage.Click
        Response.Redirect("Home.aspx")
    End Sub

    Private Sub Signup_LoadComplete(sender As Object, e As EventArgs) Handles Me.LoadComplete
        Dim SQL As New SQLManager
        SQL.SetDatabase("Main")
        Dim query As String

        query = $"SELECT provDesc FROM tblAddress_Province"
        SQL.ReadQuery(query)
        'SQL.ExecNonQuery(query) - ito gagamitin mo pag insert or update

        While SQL.SQLDR.Read
            Debug.WriteLine(SQL.SQLDR("provDesc").ToString)

        End While
    End Sub

    Private Sub ddlRegion_SelectedIndexChanged(sender As Object, e As EventArgs) Handles ddlRegion.SelectedIndexChanged
        ddlProvince.Items.Clear()
        ddlProvince.Items.Add("--Select Province--")
        ddlProvince.DataSource = LoadtblAddress_Province(ddlRegion.SelectedValue).ToArray
        ddlProvince.DataBind()
    End Sub

    Private Sub ddlProvince_SelectedIndexChanged(sender As Object, e As EventArgs) Handles ddlProvince.SelectedIndexChanged
        If ddlProvince.SelectedValue = "--Select Province--" Then
            Exit Sub
        End If

        ddlCity.Items.Clear()
        ddlCity.Items.Add("--Select City--")
        ddlCity.DataSource = LoadtblAddress_CityMunicipality(ddlProvince.SelectedValue).ToArray
        ddlCity.DataBind()
    End Sub

    Private Sub ddlCity_SelectedIndexChanged(sender As Object, e As EventArgs) Handles ddlCity.SelectedIndexChanged
        If ddlCity.SelectedValue = "--Select City--" Then
            Exit Sub
        End If

        ddlBarangay.Items.Clear()
        ddlBarangay.Items.Add("--Select Barangay--")
        ddlBarangay.DataSource = LoadtblAddress_Brgy(ddlCity.SelectedValue).ToArray
        ddlBarangay.DataBind()
    End Sub

End Class
