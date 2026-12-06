Imports System
Imports System.Web
' Shared code-behind for the master page. The look lives in Site.master and Content/css.
Partial Class SiteMaster
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ltlHead.Text = HeadExtras(Page)
    End Sub
End Class
