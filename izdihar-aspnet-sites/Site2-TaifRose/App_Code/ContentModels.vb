Imports System.Collections.Generic

' ---------------------------------------------------------------------------
'  Plain data classes used by every page. They are filled from the XML files
'  in App_Data and from the image folders under Content/.
' ---------------------------------------------------------------------------

Public Class ImageItem
    Public Property Url As String
    Public Property FileName As String
    Public Property Alt As String
    Public Property Caption As String
    Public Property Category As String
End Class

Public Class CategoryItem
    Public Property Key As String
    Public Property Label As String
    Public Property Count As Integer
End Class

Public Class FeatureItem
    Public Property Key As String
    Public Property Text As String
    Public Property Detail As String
    Public Property Group As String
End Class

Public Class HallItem
    Public Property Id As String
    Public Property Name As String
    Public Property Tagline As String
    Public Property Description As String
    Public Property Section As String
    Public Property Capacity As Integer
    Public Property Featured As Boolean
    Private _highlights As New List(Of String)
    Private _images As New List(Of ImageItem)

    Public ReadOnly Property Highlights As List(Of String)
        Get
            Return _highlights
        End Get
    End Property

    Public ReadOnly Property Images As List(Of ImageItem)
        Get
            Return _images
        End Get
    End Property

    Public ReadOnly Property Cover As ImageItem
        Get
            If _images.Count > 0 Then Return _images(0)
            Return New ImageItem With {.Url = "", .Alt = Name}
        End Get
    End Property
End Class

Public Class VenueInfo
    Public Property Name As String
    Public Property ShortName As String
    Public Property City As String
    Public Property Phone As String
    Public Property PhoneDisplay As String
    Public Property WhatsApp As String
    Public Property Email As String
    Public Property MapUrl As String
    Public Property StartingPrice As Integer
    Public Property DepositPercent As Integer
    Public Property WomenHallCapacity As Integer
    Private _features As New List(Of FeatureItem)

    Public ReadOnly Property Features As List(Of FeatureItem)
        Get
            Return _features
        End Get
    End Property
End Class
