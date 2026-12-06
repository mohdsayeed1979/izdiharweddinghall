Imports System
Imports System.Web
' About page (Site 3 only). Content comes from App_Data/strings.xml via SiteHelpers.
Partial Class AboutPage
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        SetPageMeta(Me, "about")
        If Not IsPostBack Then DataBind()
    End Sub
End Class
