Public Class PaymentMethod
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub
    Protected Sub btnSubmit_Click(sender As Object, e As EventArgs)
        ' Handle button click event or any other server-side logic here
        ' You can use visa.Checked, mastercard.Checked, paypal.Checked, AMEX.Checked to determine the selected payment method
    End Sub
End Class
