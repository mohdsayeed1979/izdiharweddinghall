Imports System
Imports System.Web
' Events page (Site 3 only). Text from App_Data/strings.xml, photos from Content/stock and Content/gallery.
Partial Class EventsPage
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        SetPageMeta(Me, "events")
        If Not IsPostBack Then DataBind()
    End Sub
End Class
