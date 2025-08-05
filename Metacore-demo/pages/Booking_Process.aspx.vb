Imports System.Data.SqlClient
Imports System.Net
Imports System.Net.Mail
Imports System.Net.Configuration
Public Class Booking_Process
    Inherits System.Web.UI.Page
    Private hotelID As String

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadDataFromDatabase()
        End If
    End Sub

    Private Sub LoadDataFromDatabase()
        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String

        Try
            ' Retrieve session email
            Dim userEmail As String = If(Session("email") IsNot Nothing, Session("email").ToString(), "")

            ' Set session email to the email address textbox
            txtEmailAddress.Text = userEmail

            query = "SELECT HotelName, PropertyType, BedPreference, Meals, RoomFacilities, Facilities, Location, Price FROM tblRoom WHERE HotelID = @HotelID"

            hotelID = Request.QueryString("HotelID")

            If String.IsNullOrEmpty(hotelID) Then
                Response.Redirect("rooms.aspx")
            End If

            SQL.AddParam("@HotelID", CInt(hotelID))
            SQL.ReadQuery(query)

            If SQL.SQLDR.Read Then
                ' Your existing code to populate other textboxes
                txtHotelName.Text = SQL.SQLDR("HotelName").ToString
                txtPropertyType.Text = SQL.SQLDR("PropertyType").ToString
                txtBedPreference.Text = SQL.SQLDR("BedPreference").ToString
                txtMeals.Text = SQL.SQLDR("Meals").ToString
                txtRoomfacilities.Text = SQL.SQLDR("RoomFacilities").ToString
                txtFacilities.Text = SQL.SQLDR("Facilities").ToString
                txtLocation.Text = SQL.SQLDR("Location").ToString
                txtPrice.Text = CDec(SQL.SQLDR("Price").ToString)
            End If
        Catch ex As Exception
            ' Handle the exception, log it, or display an error message
        Finally

        End Try
    End Sub

    Protected Sub btnBookNow_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnBookNow.Click
        Dim firstName As String = txtFirstName.Text
        Dim lastName As String = txtLastName.Text
        Dim phoneNumber As String = txtPhoneNumber.Text
        Dim emailAddress As String = txtEmailAddress.Text
        Dim checkInDate As Date = Date.Parse(txtCheckInDate.Text)
        Dim checkInTime As DateTime = DateTime.Parse(txtCheckInTime.Text)
        Dim checkOutDate As Date = Date.Parse(txtCheckOutDate.Text)
        Dim checkOutTime As DateTime = DateTime.Parse(txtCheckOutTime.Text)
        Dim hotelName As String = txtHotelName.Text
        Dim propertyType As String = txtPropertyType.Text
        Dim bedPreference As String = txtBedPreference.Text
        Dim meals As String = txtMeals.Text
        Dim roomFacilities As String = txtRoomfacilities.Text
        Dim facilities As String = txtFacilities.Text
        Dim location As String = txtLocation.Text
        Dim price As Decimal = Decimal.Parse(txtPrice.Text)

        Dim SQL As New SQLManager
        SQL.SetDatabase("demoproject")
        Dim query As String

        query = "INSERT INTO HotelBookings (FirstName, LastName, PhoneNumber, EmailAddress, CheckInDate, CheckInTime, CheckOutDate, CheckOutTime, HotelName, PropertyType, BedPreference, Meals, RoomFacilities, Facilities, Location, Price) VALUES (@FirstName, @LastName, @PhoneNumber, @EmailAddress, @CheckInDate, @CheckInTime, @CheckOutDate, @CheckOutTime, @HotelName, @PropertyType, @BedPreference, @Meals, @RoomFacilities, @Facilities, @Location, @Price)"

        SQL.AddParam("@FirstName", firstName)
        SQL.AddParam("@LastName", lastName)
        SQL.AddParam("@PhoneNumber", phoneNumber)
        SQL.AddParam("@EmailAddress", emailAddress)
        SQL.AddParam("@CheckInDate", checkInDate)
        SQL.AddParam("@CheckInTime", checkInTime)
        SQL.AddParam("@CheckOutDate", checkOutDate)
        SQL.AddParam("@CheckOutTime", checkOutTime)
        SQL.AddParam("@HotelName", hotelName)
        SQL.AddParam("@PropertyType", propertyType)
        SQL.AddParam("@BedPreference", bedPreference)
        SQL.AddParam("@Meals", meals)
        SQL.AddParam("@RoomFacilities", roomFacilities)
        SQL.AddParam("@Facilities", facilities)
        SQL.AddParam("@Location", location)
        SQL.AddParam("@Price", price)

        SQL.ExecNonQuery(query)
        Dim hotelID As Integer = CInt(Request.QueryString("HotelID"))
        UpdateAvailabilityStatus(hotelID)

        'ComposeMsg(lastName & "," & firstName, phoneNumber, hotelName, propertyType, bedPreference, meals, roomFacilities, facilities)
        Dim sweetAlertScript As String = "Swal.fire({ title: 'Booking successful!', text: 'Proceed to payment.', icon: 'success' }).then(function() { window.location.href = 'PaymentMethod.aspx'; });"
        ClientScript.RegisterStartupScript(Me.GetType(), "BookingSweetAlert", sweetAlertScript, True)
    End Sub

    Private Sub UpdateAvailabilityStatus(ByVal hotelID As Integer)

        ' Update room availability status in the database
        Dim SQL As New SQLManager
            SQL.SetDatabase("demoproject")

        Dim updateQuery As String = "UPDATE tblRoom SET Availability = 'Room Occupied' WHERE HotelID = @HotelID"
        SQL.AddParam("@HotelID", hotelID)
            SQL.ExecNonQuery(updateQuery)

    End Sub

    '    Protected Sub ComposeMsg(ByVal empname As String, phoneNumber As String, hotelName As String, propertyType As String, bedPreference As String, meals As String, roomFacilities As String, facilities As String)

    '        Dim body2 As String
    '        Dim hotellogo As String = "<img align='center' border='0' class='center autowidth' src='https://i.ibb.co/yhGXGk2/illustration-logo-grand-hotel-boutique-vintage-design-free-vector.jpg' style='text-decoration: none; -ms-interpolation-mode: bicubic; height: auto; border: 0; width: 100%; max-width:210px; display: block;' width='300' />"
    '        Dim logo As String
    '        Dim email As String


    '        logo = hotellogo
    '        email = txtEmailAddress.Text


    '        body2 = "<!DOCTYPE html Public '-//W3C//DTD XHTML 1.0 Transitional //EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>
    '<html xmlns='http://www.w3.org/1999/xhtml' xmlns:o='urn:schemas-microsoft-com:office:office' xmlns:v='urn:schemas-microsoft-com:vml'>

    '<head>
    '    <!--[if gte mso 9]><xml><o:OfficeDocumentSettings><o:AllowPNG/><o:PixelsPerInch>96</o:PixelsPerInch></o:OfficeDocumentSettings></xml><![endif]-->
    '    <meta content='text/html; charset=utf-8' http-equiv='Content-Type' />
    '    <meta content='width=device-width' name='viewport' />
    '    <!--[if !mso]><!-->
    '    <meta content='IE=edge' http-equiv='X-UA-Compatible' />
    '    <!--<![endif]-->
    '    <title></title>
    '    <!--[if !mso]><!-->
    '    <!--<![endif]-->
    '    <style type='text/css'>
    '        body {
    '            margin: 0;
    '            padding: 0;
    '        }

    '        table,
    '        td,
    '        tr {
    '            vertical-align: top;
    '            border-collapse: collapse;
    '        }

    '        * {
    '            line-height: inherit;
    '        }

    '        a[x-apple-data-detectors=true] {
    '            color: inherit !important;
    '            text-decoration: none !important;
    '        }

    '        span {
    '            line-height: 1;
    '        }

    '        p {
    '            margin: 0 0 10px 0;
    '            padding: 0;
    '        }

    '        div {
    '            margin-bottom: 0px;
    '        }
    '    </style>
    '    <style id='media-query' type='text/css'>
    '        @media (max-width: 520px) {
    '            .block-grid,
    '            .col {
    '                min-width: 320px !important;
    '                max-width: 100% !important;
    '                display: block !important;
    '            }
    '            .block-grid {
    '                width: 100% !important;
    '            }
    '            .col {
    '                width: 100% !important;
    '            }
    '            .col_cont {
    '                margin: 0 auto;
    '            }
    '            img.fullwidth,
    '            img.fullwidthOnMobile {
    '                max-width: 100% !important;
    '            }
    '            .no-stack .col {
    '                min-width: 0 !important;
    '                display: table-cell !important;
    '            }
    '            .no-stack.two-up .col {
    '                width: 50% !important;
    '            }
    '            .no-stack .col.num2 {
    '                width: 16.6% !important;
    '            }
    '            .no-stack .col.num3 {
    '                width: 25% !important;
    '            }
    '            .no-stack .col.num4 {
    '                width: 33% !important;
    '            }
    '            .no-stack .col.num5 {
    '                width: 41.6% !important;
    '            }
    '            .no-stack .col.num6 {
    '                width: 50% !important;
    '            }
    '            .no-stack .col.num7 {
    '                width: 58.3% !important;
    '            }
    '            .no-stack .col.num8 {
    '                width: 66.6% !important;
    '            }
    '            .no-stack .col.num9 {
    '                width: 75% !important;
    '            }
    '            .no-stack .col.num10 {
    '                width: 83.3% !important;
    '            }
    '            .video-block {
    '                max-width: none !important;
    '            }
    '            .mobile_hide {
    '                min-height: 0px;
    '                max-height: 0px;
    '                max-width: 0px;
    '                display: none;
    '                overflow: hidden;
    '                font-size: 0px;
    '            }
    '            .desktop_hide {
    '                display: block !important;
    '                max-height: none !important;
    '            }
    '        }
    '    </style>
    '    <style id='icon-media-query' type='text/css'>
    '        @media (max-width: 520px) {
    '            .icons-inner {
    '                text-align: center;
    '            }
    '            .icons-inner td {
    '                margin: 0 auto;
    '            }
    '        }
    '    </style>
    '    <style type='text/css'>
    '        body {
    '            margin: 0;
    '            padding: 0;
    '            font-family: 'Arial', sans-serif;
    '            background-color: #f4f4f4;
    '        }

    '        table,
    '        td,
    '        tr {
    '            vertical-align: top;
    '            border-collapse: collapse;
    '        }

    '        * {
    '            line-height: inherit;
    '        }

    '        a[x-apple-data-detectors=true] {
    '            color: inherit !important;
    '            text-decoration: none !important;
    '        }

    '        span {
    '            line-height: 1;
    '        }

    '        p {
    '            margin: 0 0 10px 0;
    '            padding: 0;
    '        }

    '        div {
    '            margin-bottom: 0px;
    '        }

    '        h1 {
    '            color: #333;
    '            font-family: 'Arial', sans-serif;
    '            font-size: 24px;
    '            font-weight: bold;
    '            text-align: center;
    '            margin-top: 10px;
    '            margin-bottom: 10px;
    '        }

    '        .custom-content {
    '            display: grid;
    '            grid-template-columns: 1fr 2fr;
    '            gap: 20px;
    '            margin-top: 20px;
    '        }

    '        .custom-content img {
    '            width: 100%;
    '            height: auto;
    '            border-radius: 10px;
    '            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    '        }

    '        .text-overlay {
    '            background: linear-gradient(to bottom, #87CEEB, #87CEFA);
    '            padding: 20px;
    '            border-radius: 10px;
    '        }

    '        .reservation-details p {
    '            font-size: 14px;
    '            line-height: 1.2;
    '            word-break: break-word;
    '            mso-line-height-alt: 17px;
    '            margin: 0;
    '        }

    '        .reservation-details span {
    '            color: red;
    '            font-size: 16px;
    '            font-weight: bold;
    '        }

    '        .message {
    '            font-size: 14px;
    '            color: #555555;
    '            margin-top: 20px;
    '        }

    '        hr {
    '            border-top: 1px solid #BBBBBB;
    '            margin-top: 20px;
    '        }
    '    </style>
    '    <style>
    '        body {
    '            font-family: 'Arial', sans-serif;
    '            background-color: #f8f9fa;
    '            display: flex;
    '            align-items: center;
    '            justify-content: center;
    '            height: 100vh;
    '            margin: 0;
    '            text-align: center;
    '            /* Center align all text content */
    '        }

    '        .custom-background {
    '            background: linear-gradient(to bottom, #ffffff, #87CEEB);
    '            border-radius: 8px;
    '            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
    '            padding: 20px;
    '            max-width: 400px;
    '            width: 100%;
    '            margin: auto;
    '        }

    '        .reservation-details {
    '            color: #495057;
    '            font-size: 16px;
    '            line-height: 1.5;
    '        }

    '        .reservation-details p {
    '            margin-bottom: 10px;
    '        }

    '        .reservation-details span {
    '            font-weight: bold;
    '            color: #007bff;
    '        }

    '        /* SweetAlert button styling */

    '        .swal2-popup {
    '            border-radius: 8px;
    '        }

    '        .swal2-title {
    '            font-size: 24px;
    '            color: #343a40;
    '        }

    '        .swal2-content {
    '            font-size: 16px;
    '            color: #495057;
    '        }
    '    </style>
    '</head>
    '</head>


    '<body>
    '    </head>

    '    <body class='clean-body' style='margin: 0; padding: 0; -webkit-text-size-adjust: 100%; background-color: #FFFFFF; line-height: 1; font-size: 16px;'>

    '        <table bgcolor='#FFFFFF' cellpadding='0' cellspacing='0' class='nl-container' role='presentation' style='table-layout: fixed; vertical-align: top; min-width: 320px; border-spacing: 0; border-collapse: collapse; mso-table-lspace: 0pt; mso-table-rspace: 0pt; background-color: #FFFFFF; width: 100%;' valign='top' width='100%'>
    '            <tbody>
    '                <tr style='vertical-align: top;' valign='top'>
    '                    <td style='word-break: break-word; vertical-align: top;' valign='top'>

    '                        <div style='background-color:transparent;'>
    '                            <div class='block-grid' style='min-width: 320px; max-width: 500px; overflow-wrap: break-word; word-wrap: break-word; word-break: break-word; Margin: 0 auto; background-color: transparent;'>
    '                                <div style='border-collapse: collapse;display: table;width: 100%;background-color:transparent;'>

    '                                    <div class='col num12' style='min-width: 320px; max-width: 500px; display: table-cell; vertical-align: top; width: 500px;'>
    '                                        <div class='col_cont' style='width:100% !important;'>
    '                                            <!--[if (!mso)&(!IE)]><!-->
    '                                            <div style='border-top:0px solid transparent; border-left:0px solid transparent; border-bottom:0px solid transparent; border-right:0px solid transparent; padding-top:0px; padding-bottom:0px; padding-right: 0px; padding-left: 0px;'>
    '                                                <!--<![endif]-->
    '                                                <div align='center' class='img-container center autowidth' style='padding-right: 0px;padding-left: 0px;'>
    '                                                    <!--[if mso]><table width='100%' cellpadding='0' cellspacing='0' border='0'><tr style='line-height:0px'><td style='padding-right: 0px;padding-left: 0px;' align='center'><![endif]-->" & logo & "
    '                                                    <!--[if mso]></td></tr></table><![endif]-->
    '                                                </div>
    '<br>
    '                                            </div>

    '                                        </div>
    '                                    </div>

    '                                </div>
    '                            </div>
    '                        </div>
    '                        <div style='background-color:transparent;margin: 0 auto; padding: 0;'>
    '                            <div class='block-grid' style='min-width: 320px; max-width: 500px; overflow-wrap: break-word; word-wrap: break-word; word-break: break-word; Margin: 0 auto; background-color: transparent;'>
    '                                <div style='border-collapse: collapse;display: table;width: 100%;background-color:transparent;'>

    '                                    <div class='col num12' style='min-width: 320px; max-width: 500px; display: table-cell; vertical-align: top; width: 500px;'>
    '                                        <div class='col_cont' style='width:100% !important;'>

    '                                            <div style='border-top:0px solid transparent; border-left:0px solid transparent; border-bottom:0px solid transparent; border-right:0px solid transparent; padding-top:0px; padding-bottom:5px; padding-right: 0px; padding-left: 0px;'>

    '                                                <table border='0' cellpadding='0' cellspacing='0' class='divider' role='presentation' style='table-layout: fixed; vertical-align: top; border-spacing: 0; border-collapse: collapse; mso-table-lspace: 0pt; mso-table-rspace: 0pt; min-width: 100%; -ms-text-size-adjust: 100%; -webkit-text-size-adjust: 100%;' valign='top' width='100%'>
    '                                                    <tbody>
    '                                                        <tr style='vertical-align: top;' valign='top'>
    '                                                            <td class='divider_inner' style='word-break: break-word; vertical-align: top; min-width: 100%; -ms-text-size-adjust: 100%; -webkit-text-size-adjust: 100%; padding-top: 0px; padding-right: 10px; padding-bottom: 10px; padding-left: 10px;' valign='top'>
    '                                                                <table align='center' border='0' cellpadding='0' cellspacing='0' class='divider_content' role='presentation' style='table-layout: fixed; vertical-align: top; border-spacing: 0; border-collapse: collapse; mso-table-lspace: 0pt; mso-table-rspace: 0pt; border-top: 1px solid #BBBBBB; width: 100%;' valign='top' width='100%'>
    '                                                                    <tbody>
    '                                                                        <tr style='vertical-align: top;' valign='top'>
    '                                                                            <td style='word-break: break-word; vertical-align: top; -ms-text-size-adjust: 100%; -webkit-text-size-adjust: 100%;' valign='top'><span></span></td>
    '                                                                        </tr>
    '                                                                    </tbody>
    '                                                                </table>
    '                                                            </td>
    '                                                        </tr>
    '                                                    </tbody>
    '                                                </table>

    '                                            </div>

    '                                        </div>
    '                                    </div>

    '                                </div>
    '                            </div>
    '                        </div>
    '                        <div style='background-color:transparent;margin: 0 auto; padding: 0;'>
    '                            <div class='block-grid' style='min-width: 320px; max-width: 500px; overflow-wrap: break-word; word-wrap: break-word; word-break: break-word; Margin: 0 auto; background-color: transparent;'>
    '                                <div style='border-collapse: collapse;display: table;width: 100%;background-color:transparent;'>

    '                                    <div class='col num12' style='min-width: 320px; max-width: 500px; display: table-cell; vertical-align: top; width: 500px;'>
    '                                        <div class='col_cont' style='width:100% !important;'>

    '                                            <div style='border-top:0px solid transparent; border-left:0px solid transparent; border-bottom:0px solid transparent; border-right:0px solid transparent; padding-top:0px; padding-bottom:0px; padding-right: 0px; padding-left: 0px;'>

    '                                                <table cellpadding='0' cellspacing='0' role='presentation' style='table-layout: fixed; vertical-align: top; border-spacing: 0; border-collapse: collapse; mso-table-lspace: 0pt; mso-table-rspace: 0pt;' valign='top' width='100%'>
    '                                                    <tr style='vertical-align: top;' valign='top'>
    '                                                        <td align='center' style='word-break: break-word; vertical-align: top; padding-bottom: 0px; padding-left: 0px; padding-right: 0px; padding-top: 0px; text-align: center; width: 100%;' valign='top' width='100%'>
    '                                                            <h1 style='color:#555555;direction:ltr;font-family:Arial, Helvetica Neue, Helvetica, sans-serif;font-size:16px;font-weight:normal;letter-spacing:normal;line-height:0%;text-align:center;margin-top:0;margin-bottom:0;'><strong> --- Hotel Email Demo --- </strong></h1>
    '                                                        </td>
    '                                                    </tr>
    '                                                </table>

    '                                            </div>

    '                                        </div>
    '                                    </div>

    '                                </div>
    '                            </div>
    '                        </div>

    '                        <div style='background-color:transparent;margin: 0 auto; padding: 0;'>
    '                            <div class='block-grid' style='min-width: 320px; max-width: 500px; overflow-wrap: break-word; word-wrap: break-word; word-break: break-word; Margin: 0 auto; background-color: transparent;'>
    '                                <div style='border-collapse: collapse;display: table;width: 100%;background-color:transparent;'>

    '                                    <div class='col num12' style='min-width: 320px; max-width: 500px; display: table-cell; vertical-align: top; width: 500px;'>
    '                                        <div class='col_cont' style='width:100% !important;'>

    '                                            <div style='border-top:0px solid transparent; border-left:0px solid transparent; border-bottom:0px solid transparent; border-right:0px solid transparent; padding-top:0px; padding-bottom:5px; padding-right: 0px; padding-left: 0px;'>

    '                                                <div style='color:#555555;font-family:Arial, Helvetica Neue, Helvetica, sans-serif;line-height:1.2;padding-top:0px;padding-right:10px;padding-bottom:10px;padding-left:10px;'>
    '                                                    <div class='txtTinyMce-wrapper' style='line-height: .5; font-size: 12px; color: #555555; font-family: Arial, Helvetica Neue, Helvetica, sans-serif; mso-line-height-alt: 14px;'> <br><br>

    '                                                        <hr><br>
    '                                                        <div class='custom-background'>
    '                                                            <div class='reservation-details'>
    '                                                                <p>
    '                                                                    Thank you for choosing to stay with us! We are delighted to confirm your reservation. Below are the details for your reference:
    '                                                                </p>
    '                                                                <br><br>
    '                                                                <p>Name: <span>" & empname & "</span></p>
    '                                                                <p>Phone Number: <span>" & phoneNumber & "</span></p>
    '                                                                <p>Hotel Name: <span>" & hotelName & "</span></p>
    '                                                                <p>Property Type: <span>" & propertyType & "</span></p>
    '                                                                <p>Bed Preference: <span>" & bedPreference & "</span></p>
    '                                                                <p>Meals: <span>" & meals & "</span></p>
    '                                                                <p>Room Facilities: <span>" & roomFacilities & "</span></p>
    '                                                                <p>Facilities: <span>" & facilities & "</span></p>
    '                                                                <br><br>
    '                                                                <p>
    '                                                                    If you have any special requests or need further assistance, feel free to contact us. We look forward to providing you with a comfortable and enjoyable stay.
    '                                                                </p>
    '                                                                <br><br>
    '                                                                <p>
    '                                                                    Safe travels, and we can't wait to welcome you!
    '                                                                </p>
    '                                                            </div>
    '                                                        </div>
    '                                                    </div>
    '                                                </div>
    '                                            </div>

    '                                        </div>

    '                                    </div>

    '                                </div>

    '                            </div>

    '                        </div>

    '                        </div>

    '                        <div style='background-color:transparent;margin: 0 auto; padding: 0;'>
    '                            <div class='block-grid' style='min-width: 320px; max-width: 500px; overflow-wrap: break-word; word-wrap: break-word; word-break: break-word; Margin: 0 auto; background-color: transparent;'>
    '                                <div style='border-collapse: collapse;display: table;width: 100%;background-color:transparent;'>

    '                                    <div class='col num12' style='min-width: 320px; max-width: 500px; display: table-cell; vertical-align: top; width: 500px;'>
    '                                        <div class='col_cont' style='width:100% !important;'>

    '                                            <div style='border-top:0px solid transparent; border-left:0px solid transparent; border-bottom:0px solid transparent; border-right:0px solid transparent; padding-top:0px; padding-bottom:5px; padding-right: 0px; padding-left: 0px;'>

    '                                                <table border='0' cellpadding='0' cellspacing='0' class='divider' role='presentation' style='table-layout: fixed; vertical-align: top; border-spacing: 0; border-collapse: collapse; mso-table-lspace: 0pt; mso-table-rspace: 0pt; min-width: 100%; -ms-text-size-adjust: 100%; -webkit-text-size-adjust: 100%;' valign='top' width='100%'>
    '                                                    <tbody>
    '                                                        <tr style='vertical-align: top;' valign='top'>
    '                                                            <td class='divider_inner' style='word-break: break-word; vertical-align: top; min-width: 100%; -ms-text-size-adjust: 100%; -webkit-text-size-adjust: 100%; padding-top: 0px; padding-right: 10px; padding-bottom: 0px; padding-left: 10px;' valign='top'>
    '                                                                <table align='center' border='0' cellpadding='0' cellspacing='0' class='divider_content' role='presentation' style='table-layout: fixed; vertical-align: top; border-spacing: 0; border-collapse: collapse; mso-table-lspace: 0pt; mso-table-rspace: 0pt; border-top: 1px solid #BBBBBB; width: 100%;' valign='top' width='100%'>
    '                                                                    <tbody>
    '                                                                        <tr style='vertical-align: top;' valign='top'>
    '                                                                            <td style='word-break: break-word; vertical-align: top; -ms-text-size-adjust: 100%; -webkit-text-size-adjust: 100%;' valign='top'><span></span></td>
    '                                                                        </tr>
    '                                                                    </tbody>
    '                                                                </table>
    '                                                            </td>
    '                                                        </tr>
    '                                                    </tbody>
    '                                                </table>

    '                                            </div>

    '                                        </div>
    '                                    </div>

    '                                </div>
    '                            </div>
    '                        </div>
    '                        <div style='background-color:transparent;margin: 0 auto; padding: 0;'>
    '                            <div class='block-grid' style='min-width: 320px; max-width: 500px; overflow-wrap: break-word; word-wrap: break-word; word-break: break-word; Margin: 0 auto; background-color: transparent;'>
    '                                <div style='border-collapse: collapse;display: table;width: 100%;background-color:transparent;'>

    '                                    <div class='col num12' style='min-width: 320px; max-width: 500px; display: table-cell; vertical-align: top; width: 500px;'>
    '                                        <div class='col_cont' style='width:100% !important;'>

    '                                            <div style='border-top:0px solid transparent; border-left:0px solid transparent; border-bottom:0px solid transparent; border-right:0px solid transparent; padding-top:0px; padding-bottom:0px; padding-right: 0px; padding-left: 0px;'>

    '                                            </div>

    '                                        </div>
    '                                    </div>

    '                                </div>
    '                            </div>
    '                        </div>

    '                    </td>
    '                </tr>
    '            </tbody>
    '        </table>

    '    </body>

    '</html>"

    '        If IsValidEmailFormat(email) Then
    '            SendEmail(email, "Hotel Email Demo", body2)
    '        End If

    '    End Sub

    '    Protected Sub SendEmail(email As String, subject As String, message As String)
    '        Dim smtpSection As SmtpSection = CType(ConfigurationManager.GetSection("system.net/mailSettings/smtp"), SmtpSection)
    '        Dim mm As MailMessage = New MailMessage(smtpSection.From, email)
    '        mm.Subject = subject
    '        mm.Body = message
    '        mm.IsBodyHtml = True

    '        Dim smtp As SmtpClient = New SmtpClient
    '        smtp.Host = smtpSection.Network.Host
    '        smtp.EnableSsl = smtpSection.Network.EnableSsl
    '        Dim networkCred As NetworkCredential = New NetworkCredential(smtpSection.Network.UserName, smtpSection.Network.Password)
    '        smtp.UseDefaultCredentials = smtpSection.Network.DefaultCredentials
    '        smtp.Credentials = networkCred
    '        smtp.Port = smtpSection.Network.Port
    '        smtp.Send(mm)
    '    End Sub

    Function IsValidEmailFormat(ByVal s As String) As Boolean
        Return Regex.IsMatch(s, "^([0-9a-zA-Z]([-\.\w]*[0-9a-zA-Z])*@([0-9a-zA-Z][-\w]*[0-9a-zA-Z]\.)+[a-zA-Z]{2,9})$")
    End Function


End Class