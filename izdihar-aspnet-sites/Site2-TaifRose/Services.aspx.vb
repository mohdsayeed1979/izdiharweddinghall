Imports System
Imports System.Web
' Shared code-behind: all content comes from App_Data and Content/ via SiteHelpers.
' The page markup binds to it with <%# %> expressions, so this file stays the same in every design.
Partial Class ServicesPage
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        SetPageMeta(Me, "services")
        If Not IsPostBack Then DataBind()
    End Sub
End Class
