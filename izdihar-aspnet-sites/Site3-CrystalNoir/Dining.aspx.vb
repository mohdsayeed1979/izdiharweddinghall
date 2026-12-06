Imports System
Imports System.Web
' Dining page (Site 3 only). Text from App_Data/strings.xml, photos from Content/stock and Content/gallery.
Partial Class DiningPage
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        SetPageMeta(Me, "dining")
        If Not IsPostBack Then DataBind()
    End Sub
End Class
