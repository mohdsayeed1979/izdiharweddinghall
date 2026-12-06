Imports System
Imports System.Web
Imports System.Web.UI.WebControls
Imports System.Collections.Generic
Imports System.Globalization
Imports System.Linq

' Shared code-behind for the booking / enquiry page.
' Enquiries are saved to App_Data/enquiries.xml (see SiteHelpers.SaveEnquiry).
Partial Class ContactPage
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        SetPageMeta(Me, "contact")
        btnSend.Text = T("form.send")
        If Not IsPostBack Then
            ddlHall.Items.Clear()
            For Each h In Halls()
                ddlHall.Items.Add(New ListItem(h.Name, h.Id))
            Next
            ddlHall.Items.Add(New ListItem(T("form.hall.undecided"), "undecided"))
            Dim wanted = Request.QueryString("hall")
            If wanted IsNot Nothing AndAlso ddlHall.Items.FindByValue(wanted) IsNot Nothing Then
                ddlHall.SelectedValue = wanted
            End If

            ddlType.Items.Clear()
            For Each key In New String() {"wedding", "engagement", "reception", "other"}
                ddlType.Items.Add(New ListItem(T("form.type." & key), key))
            Next
            DataBind()
        End If
    End Sub

    Protected Sub btnSend_Click(sender As Object, e As EventArgs) Handles btnSend.Click
        ' Honeypot: real visitors never see or fill this field.
        If txtWebsite.Text.Trim() <> "" Then
            ShowThanks("IZD-0")
            Return
        End If

        Dim errors As New List(Of String)
        Dim name = txtName.Text.Trim()
        Dim phone = txtPhone.Text.Trim()
        Dim email = txtEmail.Text.Trim()
        Dim guests = txtGuests.Text.Trim()
        Dim eventDate = txtDate.Text.Trim()
        Dim message = txtMessage.Text.Trim()

        If name.Length < 2 OrElse name.Length > 80 Then errors.Add(T("form.err.name"))
        Dim digits = New String(phone.Where(Function(c) Char.IsDigit(c)).ToArray())
        If digits.Length < 8 OrElse digits.Length > 15 Then errors.Add(T("form.err.phone"))
        If email <> "" AndAlso (email.Length > 120 OrElse Not email.Contains("@") OrElse Not email.Contains(".")) Then errors.Add(T("form.err.email"))
        Dim guestCount As Integer
        If guests <> "" AndAlso (Not Integer.TryParse(guests, guestCount) OrElse guestCount < 1 OrElse guestCount > 5000) Then errors.Add(T("form.err.guests"))
        Dim parsedDate As DateTime
        If eventDate <> "" AndAlso (Not DateTime.TryParseExact(eventDate, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, parsedDate) OrElse parsedDate < DateTime.Today) Then errors.Add(T("form.err.date"))
        If message.Length > 2000 Then message = message.Substring(0, 2000)

        If errors.Count > 0 Then
            ltlErrors.Text = "<ul class=""form-errors"" role=""alert"">" &
                String.Join("", errors.Select(Function(x) "<li>" & HttpUtility.HtmlEncode(x) & "</li>")) & "</ul>"
            Return
        End If

        Dim fields As New Dictionary(Of String, String)
        fields("name") = name
        fields("phone") = phone
        fields("email") = email
        fields("eventType") = ddlType.SelectedItem.Text
        fields("hall") = ddlHall.SelectedItem.Text
        fields("date") = eventDate
        fields("guests") = guests
        fields("message") = message

        Dim reference = SaveEnquiry(fields)

        Dim wa = TF("wa.enquiry", reference, name, ddlType.SelectedItem.Text, ddlHall.SelectedItem.Text,
                    If(eventDate = "", "-", eventDate), If(guests = "", "-", guests))
        lnkWhatsApp.NavigateUrl = WhatsAppUrl(wa)
        ShowThanks(reference)
    End Sub

    Private Sub ShowThanks(reference As String)
        ltlErrors.Text = ""
        ltlReference.Text = HttpUtility.HtmlEncode(reference)
        pnlForm.Visible = False
        pnlThanks.Visible = True
    End Sub
End Class
