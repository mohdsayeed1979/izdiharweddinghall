Imports System
Imports System.Collections.Generic
Imports System.Configuration
Imports System.Globalization
Imports System.IO
Imports System.Linq
Imports System.Net.Mail
Imports System.Text
Imports System.Web
Imports System.Web.Caching
Imports System.Web.Script.Serialization
Imports System.Web.UI
Imports System.Xml.Linq

' ---------------------------------------------------------------------------
'  SiteHelpers: the small content engine shared by all Izdihar sites.
'
'  * Language  : Arabic (default, RTL) and English. Switch with ?lang=en / ?lang=ar,
'                the choice is remembered in a cookie.
'  * Text      : App_Data/strings.xml       (every label on the site, ar + en)
'  * Venue     : App_Data/venue.xml         (verified facts, contact, services)
'  * Halls     : App_Data/halls.xml         (one <hall> per hall, each with its own image folder)
'  * Gallery   : every image placed in Content/gallery is shown automatically.
'                Optional captions/categories: App_Data/gallery.xml
'  * Enquiries : saved to App_Data/enquiries.xml (optional e-mail, see web.config)
'
'  Everything is cached and refreshed automatically when a file or folder changes,
'  so new pictures and halls appear without rebuilding the site.
' ---------------------------------------------------------------------------
Public Module SiteHelpers

    Public Const DefaultLang As String = "ar"
    Private Const LangCookie As String = "izd_lang"
    Private ReadOnly ImageExtensions As String() = {".jpg", ".jpeg", ".png", ".webp", ".gif", ".avif"}
    Private ReadOnly EnquiryLock As New Object()

    ' ======================================================================
    '  Language
    ' ======================================================================
    Public ReadOnly Property Lang As String
        Get
            Dim ctx = HttpContext.Current
            Dim known = TryCast(ctx.Items(LangCookie), String)
            If known IsNot Nothing Then Return known

            Dim result As String = Nothing
            Dim q = ctx.Request.QueryString("lang")
            If q = "ar" OrElse q = "en" Then
                result = q
                Dim c As New HttpCookie(LangCookie, q)
                c.Expires = DateTime.Now.AddYears(1)
                c.HttpOnly = True
                ctx.Response.Cookies.Add(c)
            Else
                Dim ck = ctx.Request.Cookies(LangCookie)
                If ck IsNot Nothing AndAlso (ck.Value = "ar" OrElse ck.Value = "en") Then result = ck.Value
            End If
            If result Is Nothing Then result = DefaultLang
            ctx.Items(LangCookie) = result
            Return result
        End Get
    End Property

    Public ReadOnly Property IsAr As Boolean
        Get
            Return Lang = "ar"
        End Get
    End Property

    Public ReadOnly Property TextDir As String
        Get
            Return If(IsAr, "rtl", "ltr")
        End Get
    End Property

    Public ReadOnly Property OtherLang As String
        Get
            Return If(IsAr, "en", "ar")
        End Get
    End Property

    Public ReadOnly Property OtherLangLabel As String
        Get
            Return If(IsAr, "English", "العربية")
        End Get
    End Property

    ''' <summary>Current page in the other language.</summary>
    Public Function SwitchLangUrl() As String
        Return LangUrl(OtherLang)
    End Function

    Public Function LangUrl(code As String) As String
        Dim req = HttpContext.Current.Request
        Dim qs = HttpUtility.ParseQueryString(req.QueryString.ToString())
        qs("lang") = code
        Return req.Path & "?" & qs.ToString()
    End Function

    ''' <summary>Returns the Arabic or English value depending on the current language.</summary>
    Public Function Pick(ar As String, en As String) As String
        If IsAr Then Return If(String.IsNullOrEmpty(ar), en, ar)
        Return If(String.IsNullOrEmpty(en), ar, en)
    End Function

    Private Function PickAttr(el As XElement) As String
        If el Is Nothing Then Return ""
        Return Pick(AttrOf(el, "ar"), AttrOf(el, "en"))
    End Function

    Private Function AttrOf(el As XElement, name As String) As String
        If el Is Nothing Then Return ""
        Dim a = el.Attribute(name)
        Return If(a Is Nothing, "", a.Value.Trim())
    End Function

    ''' <summary>Bilingual element text: &lt;x&gt;&lt;ar&gt;..&lt;/ar&gt;&lt;en&gt;..&lt;/en&gt;&lt;/x&gt; or attributes ar/en.</summary>
    Private Function PickText(el As XElement) As String
        If el Is Nothing Then Return ""
        Dim ar = AttrOf(el, "ar")
        Dim en = AttrOf(el, "en")
        If el.Element("ar") IsNot Nothing Then ar = el.Element("ar").Value.Trim()
        If el.Element("en") IsNot Nothing Then en = el.Element("en").Value.Trim()
        Return Pick(ar, en)
    End Function

    ' ======================================================================
    '  Text (App_Data/strings.xml)
    ' ======================================================================
    ''' <summary>Translated label. Unknown keys are returned as-is so they are easy to spot.</summary>
    Public Function T(key As String) As String
        Dim dict = Strings()
        Dim value As String = Nothing
        If dict.TryGetValue(key, value) Then Return value
        Return key
    End Function

    ''' <summary>Translated label with {0}, {1} placeholders.</summary>
    Public Function TF(key As String, ParamArray args As Object()) As String
        Return String.Format(CultureInfo.InvariantCulture, T(key), args)
    End Function

    Private Function Strings() As Dictionary(Of String, String)
        Dim path = MapData("strings.xml")
        Return Cached("strings|" & Lang, New String() {path},
            Function()
                Dim d As New Dictionary(Of String, String)(StringComparer.OrdinalIgnoreCase)
                If File.Exists(path) Then
                    For Each s In XDocument.Load(path).Root.Elements("s")
                        d(AttrOf(s, "k")) = PickAttr(s)
                    Next
                End If
                Return d
            End Function)
    End Function

    ' ======================================================================
    '  Venue (App_Data/venue.xml)
    ' ======================================================================
    Public ReadOnly Property Venue As VenueInfo
        Get
            Dim path = MapData("venue.xml")
            Return Cached("venue|" & Lang, New String() {path},
                Function()
                    Dim root = XDocument.Load(path).Root
                    Dim v As New VenueInfo()
                    v.Name = PickAttr(root.Element("name"))
                    v.ShortName = PickAttr(root.Element("shortName"))
                    v.City = PickAttr(root.Element("city"))
                    Dim c = root.Element("contact")
                    v.Phone = AttrOf(c, "phone")
                    v.PhoneDisplay = AttrOf(c, "phoneDisplay")
                    v.WhatsApp = AttrOf(c, "whatsapp")
                    v.Email = AttrOf(c, "email")
                    v.MapUrl = AttrOf(c, "mapUrl")
                    v.StartingPrice = ToInt(AttrOf(root.Element("pricing"), "startingPriceSAR"))
                    v.DepositPercent = ToInt(AttrOf(root.Element("pricing"), "depositPercent"))
                    v.WomenHallCapacity = ToInt(AttrOf(root.Element("capacity"), "womenHall"))
                    For Each f In root.Element("features").Elements("feature")
                        v.Features.Add(New FeatureItem With {
                            .Key = AttrOf(f, "key"),
                            .Group = AttrOf(f, "group"),
                            .Text = PickAttr(f),
                            .Detail = PickText(f.Element("detail"))})
                    Next
                    Return v
                End Function)
        End Get
    End Property

    Public Function FeaturesIn(group As String) As List(Of FeatureItem)
        Return Venue.Features.Where(Function(f) String.Equals(f.Group, group, StringComparison.OrdinalIgnoreCase)).ToList()
    End Function

    ' ======================================================================
    '  Halls (App_Data/halls.xml + one image folder per hall)
    ' ======================================================================
    Public Function Halls() As List(Of HallItem)
        Dim path = MapData("halls.xml")
        Dim folders As New List(Of String)
        folders.Add(path)
        Dim hallRoot = HttpContext.Current.Server.MapPath("~/Content/halls")
        If Directory.Exists(hallRoot) Then folders.AddRange(Directory.GetDirectories(hallRoot))
        Return Cached("halls|" & Lang, folders.ToArray(),
            Function()
                Dim list As New List(Of HallItem)
                If Not File.Exists(path) Then Return list
                For Each h In XDocument.Load(path).Root.Elements("hall")
                    Dim item As New HallItem With {
                        .Id = AttrOf(h, "id"),
                        .Capacity = ToInt(AttrOf(h, "capacity")),
                        .Featured = AttrOf(h, "featured") = "true",
                        .Name = PickText(h.Element("name")),
                        .Tagline = PickText(h.Element("tagline")),
                        .Section = PickText(h.Element("section")),
                        .Description = PickText(h.Element("description"))}
                    For Each hl In h.Elements("highlight")
                        item.Highlights.Add(PickText(hl))
                    Next
                    Dim folder = AttrOf(h, "folder")
                    If folder = "" Then folder = "~/Content/halls/" & item.Id
                    item.Images.AddRange(ImagesIn(folder))
                    If item.Images.Count = 0 Then item.Images.AddRange(Gallery().Take(4))
                    list.Add(item)
                Next
                Return list
            End Function)
    End Function

    Public Function FeaturedHall() As HallItem
        Dim all = Halls()
        Dim f = all.FirstOrDefault(Function(h) h.Featured)
        If f Is Nothing Then f = all.FirstOrDefault()
        Return f
    End Function

    Public Function TotalCapacity() As Integer
        Return Halls().Sum(Function(h) h.Capacity)
    End Function

    ' ======================================================================
    '  Images (any folder under Content/) and the gallery
    ' ======================================================================
    Public Function Gallery() As List(Of ImageItem)
        Return ImagesIn("~/Content/gallery")
    End Function

    Public Function GalleryTop(count As Integer) As List(Of ImageItem)
        Return Gallery().Take(count).ToList()
    End Function

    Public Function GalleryAt(index As Integer) As ImageItem
        Dim g = Gallery()
        If g.Count = 0 Then Return New ImageItem With {.Url = "", .Alt = ""}
        Return g(index Mod g.Count)
    End Function

    ''' <summary>Distinct categories used in App_Data/gallery.xml, with labels and counts.</summary>
    Public Function GalleryCategories() As List(Of CategoryItem)
        Return Gallery().Where(Function(i) i.Category <> "").Select(Function(i) i.Category).Distinct().
            Select(Function(c) New CategoryItem With {.Key = c, .Label = CategoryLabel(c),
                .Count = Gallery().Where(Function(i) i.Category = c).Count()}).ToList()
    End Function

    Public Function CategoryLabel(key As String) As String
        Dim label = T("cat." & key)
        Return If(label = "cat." & key, key, label)
    End Function

    ''' <summary>Every image file in a virtual folder, sorted by file name.</summary>
    Public Function ImagesIn(virtualFolder As String) As List(Of ImageItem)
        Dim phys = HttpContext.Current.Server.MapPath(virtualFolder)
        Dim captions = MapData("gallery.xml")
        Return Cached("img|" & virtualFolder.ToLowerInvariant() & "|" & Lang, New String() {phys, captions},
            Function() LoadImages(virtualFolder, phys, captions))
    End Function

    Private Function LoadImages(virtualFolder As String, phys As String, captionsPath As String) As List(Of ImageItem)
        Dim list As New List(Of ImageItem)
        If Not Directory.Exists(phys) Then Return list

        Dim meta As New Dictionary(Of String, XElement)(StringComparer.OrdinalIgnoreCase)
        If File.Exists(captionsPath) Then
            For Each im In XDocument.Load(captionsPath).Root.Elements("image")
                meta(AttrOf(im, "file")) = im
            Next
        End If

        Dim files = Directory.GetFiles(phys).
            Where(Function(f) ImageExtensions.Contains(Path.GetExtension(f).ToLowerInvariant())).
            OrderBy(Function(f) Path.GetFileName(f), StringComparer.OrdinalIgnoreCase).ToList()

        Dim baseUrl = VirtualPathUtility.ToAbsolute(VirtualPathUtility.AppendTrailingSlash(virtualFolder))
        Dim n = 0
        For Each f In files
            n += 1
            Dim name = Path.GetFileName(f)
            Dim item As New ImageItem With {
                .FileName = name,
                .Url = baseUrl & Uri.EscapeDataString(name),
                .Alt = Venue.Name & " — " & T("gallery.photo") & " " & n.ToString(CultureInfo.InvariantCulture),
                .Caption = "",
                .Category = ""}
            Dim m As XElement = Nothing
            If meta.TryGetValue(name, m) Then
                Dim alt = PickText(m.Element("alt"))
                If alt <> "" Then item.Alt = alt
                item.Caption = PickText(m.Element("caption"))
                item.Category = AttrOf(m, "category")
            End If
            list.Add(item)
        Next
        Return list
    End Function

    ''' <summary>URL of a CSS/JS file with a version stamp, so browsers pick up changes immediately.</summary>
    Public Function Asset(virtualPath As String) As String
        Dim phys = HttpContext.Current.Server.MapPath(virtualPath)
        Dim stamp = If(File.Exists(phys), File.GetLastWriteTimeUtc(phys).Ticks.ToString(CultureInfo.InvariantCulture), "0")
        Return VirtualPathUtility.ToAbsolute(virtualPath) & "?v=" & stamp
    End Function

    ''' <summary>A site image by virtual path, e.g. Img("~/Content/images/hero.webp").</summary>
    Public Function Img(virtualPath As String) As String
        Return VirtualPathUtility.ToAbsolute(virtualPath)
    End Function

    ' ======================================================================
    '  Links
    ' ======================================================================
    Public Function WhatsAppUrl(Optional message As String = Nothing) As String
        If message Is Nothing Then message = T("wa.default")
        Return "https://wa.me/" & Venue.WhatsApp & "?text=" & Uri.EscapeDataString(message)
    End Function

    Public Function TelUrl() As String
        Return "tel:" & Venue.Phone
    End Function

    Public Function MailUrl() As String
        Return "mailto:" & Venue.Email
    End Function

    Public Function Num(value As Integer) As String
        Return value.ToString("N0", CultureInfo.InvariantCulture)
    End Function

    Public Function NavClass(page As String) As String
        Dim current = Path.GetFileName(HttpContext.Current.Request.Path)
        If current = "" Then current = "Default.aspx"
        Return If(String.Equals(current, page, StringComparison.OrdinalIgnoreCase), "is-active", "")
    End Function

    ' ======================================================================
    '  Page meta, SEO and structured data
    ' ======================================================================
    Public Sub SetPageMeta(page As Page, key As String)
        page.Title = T("page." & key) & " | " & Venue.Name
        page.MetaDescription = T("meta." & key)
    End Sub

    Public Function HeadExtras(page As Page) As String
        Dim req = HttpContext.Current.Request
        Dim origin = req.Url.GetLeftPart(UriPartial.Authority)
        Dim pageUrl = origin & req.Path
        Dim hero = origin & Img("~/Content/images/hero.webp")
        Dim sb As New StringBuilder()
        sb.AppendLine("<link rel=""stylesheet"" href=""" & Enc(Asset("~/Content/css/site.css")) & """ />")
        sb.AppendLine("<link rel=""canonical"" href=""" & Enc(pageUrl & "?lang=" & Lang) & """ />")
        sb.AppendLine("<link rel=""alternate"" hreflang=""ar"" href=""" & Enc(pageUrl & "?lang=ar") & """ />")
        sb.AppendLine("<link rel=""alternate"" hreflang=""en"" href=""" & Enc(pageUrl & "?lang=en") & """ />")
        sb.AppendLine("<link rel=""alternate"" hreflang=""x-default"" href=""" & Enc(pageUrl) & """ />")
        sb.AppendLine("<meta property=""og:type"" content=""website"" />")
        sb.AppendLine("<meta property=""og:title"" content=""" & Enc(page.Title) & """ />")
        sb.AppendLine("<meta property=""og:description"" content=""" & Enc(page.MetaDescription) & """ />")
        sb.AppendLine("<meta property=""og:image"" content=""" & Enc(hero) & """ />")
        sb.AppendLine("<meta property=""og:locale"" content=""" & If(IsAr, "ar_SA", "en_US") & """ />")

        Dim v = Venue
        Dim data As New Dictionary(Of String, Object)
        data("@context") = "https://schema.org"
        data("@type") = "EventVenue"
        data("name") = v.Name
        data("url") = origin & VirtualPathUtility.ToAbsolute("~/")
        data("image") = hero
        data("telephone") = v.Phone
        data("email") = v.Email
        data("hasMap") = v.MapUrl
        data("maximumAttendeeCapacity") = TotalCapacity()
        data("priceRange") = "SAR " & v.StartingPrice & "+"
        Dim addr As New Dictionary(Of String, Object)
        addr("@type") = "PostalAddress"
        addr("addressLocality") = "Riyadh"
        addr("addressCountry") = "SA"
        data("address") = addr
        data("amenityFeature") = v.Features.Select(Function(f) New Dictionary(Of String, Object) From {
            {"@type", "LocationFeatureSpecification"}, {"name", f.Text}, {"value", True}}).ToList()
        Dim json = New JavaScriptSerializer().Serialize(data).Replace("</", "<\/")
        sb.AppendLine("<script type=""application/ld+json"">" & json & "</script>")
        Return sb.ToString()
    End Function

    Private Function Enc(s As String) As String
        Return HttpUtility.HtmlAttributeEncode(s)
    End Function

    ' ======================================================================
    '  Enquiries
    ' ======================================================================
    ''' <summary>Stores an enquiry in App_Data/enquiries.xml and returns its reference number.</summary>
    Public Function SaveEnquiry(fields As Dictionary(Of String, String)) As String
        Dim reference = "IZD-" & DateTime.Now.ToString("yyMMdd", CultureInfo.InvariantCulture) & "-" &
                        New Random().Next(1000, 9999).ToString(CultureInfo.InvariantCulture)
        Dim path = MapData("enquiries.xml")
        SyncLock EnquiryLock
            Dim doc As XDocument
            If File.Exists(path) Then
                doc = XDocument.Load(path)
            Else
                doc = New XDocument(New XElement("enquiries"))
            End If
            Dim el As New XElement("enquiry",
                New XAttribute("ref", reference),
                New XAttribute("received", DateTime.Now.ToString("s", CultureInfo.InvariantCulture)),
                New XAttribute("lang", Lang))
            For Each kv In fields
                el.Add(New XElement(kv.Key, kv.Value))
            Next
            doc.Root.Add(el)
            doc.Save(path)
        End SyncLock
        TrySendEnquiryEmail(reference, fields)
        Return reference
    End Function

    ''' <summary>Optional: set Enquiry.EmailEnabled=true and the SMTP settings in web.config.</summary>
    Private Sub TrySendEnquiryEmail(reference As String, fields As Dictionary(Of String, String))
        If ConfigurationManager.AppSettings("Enquiry.EmailEnabled") <> "true" Then Return
        Try
            Dim body As New StringBuilder()
            body.AppendLine("Reference: " & reference)
            For Each kv In fields
                body.AppendLine(kv.Key & ": " & kv.Value)
            Next
            Using msg As New MailMessage()
                msg.To.Add(ConfigurationManager.AppSettings("Enquiry.EmailTo"))
                msg.Subject = "New wedding enquiry " & reference
                msg.Body = body.ToString()
                msg.BodyEncoding = Encoding.UTF8
                Using client As New SmtpClient()
                    client.Send(msg)
                End Using
            End Using
        Catch ex As Exception
            ' The enquiry is already saved; e-mail problems must never break the form.
            System.Diagnostics.Trace.TraceWarning("Enquiry e-mail failed: " & ex.Message)
        End Try
    End Sub

    ' ======================================================================
    '  Icons (inline SVG, inherit the current text colour)
    ' ======================================================================
    Public Function Icon(key As String) As String
        Dim p As String
        Select Case key
            Case "bridalSuite" : p = "<path d=""M8 3h8l2 3-6 5-6-5z""/><circle cx=""12"" cy=""16"" r=""5""/>"
            Case "inHouseCatering" : p = "<path d=""M3 17h18M5 17a7 7 0 0 1 14 0M12 8V6M10 6h4M3 20h18""/>"
            Case "externalCatering" : p = "<path d=""M3 6h11v10H3zM14 9h4l3 3v4h-7""/><circle cx=""7"" cy=""17"" r=""2""/><circle cx=""17"" cy=""17"" r=""2""/>"
            Case "halal" : p = "<path d=""M12 3l7 3v6c0 4.5-3 7.5-7 9-4-1.5-7-4.5-7-9V6z""/><path d=""M9 12l2 2 4-4""/>"
            Case "prayerRoom" : p = "<path d=""M19 15.5A8 8 0 1 1 8.5 5a6.5 6.5 0 0 0 10.5 10.5z""/><path d=""M17 3l.6 1.4L19 5l-1.4.6L17 7l-.6-1.4L15 5l1.4-.6z""/>"
            Case "valet" : p = "<circle cx=""8"" cy=""15"" r=""4""/><path d=""M11 12l8-8M16 7l2 2M14 9l2 2""/>"
            Case "privateParking" : p = "<rect x=""4"" y=""3"" width=""16"" height=""18"" rx=""3""/><path d=""M10 17V7h3a3 3 0 0 1 0 6h-3""/>"
            Case "airportShuttle" : p = "<path d=""M22 2L11 13M22 2l-7 20-4-9-9-4z""/>"
            Case "concierge" : p = "<path d=""M4 18h16M6 18a6 6 0 0 1 12 0M12 12V9M3 21h18""/><circle cx=""12"" cy=""7"" r=""1""/>"
            Case "rooms" : p = "<path d=""M3 19V6M3 14h18v5M21 14v-2a3 3 0 0 0-3-3h-7v5""/><circle cx=""7"" cy=""11"" r=""2""/>"
            Case "restaurant" : p = "<path d=""M7 3v18M4 3v5a3 3 0 0 0 6 0V3M17 3c-2 2-2 7 0 9v9""/>"
            Case "fitness" : p = "<path d=""M6 7v10M18 7v10M3 10v4M21 10v4M6 12h12""/>"
            Case "users" : p = "<circle cx=""9"" cy=""8"" r=""4""/><path d=""M2 21a7 7 0 0 1 14 0M16 4a4 4 0 0 1 0 8M22 21a7 7 0 0 0-4-6.3""/>"
            Case "price" : p = "<path d=""M20 12l-8 8-9-9V3h8z""/><circle cx=""7.5"" cy=""7.5"" r=""1.5""/>"
            Case "calendar" : p = "<rect x=""3"" y=""5"" width=""18"" height=""16"" rx=""2""/><path d=""M3 10h18M8 3v4M16 3v4""/>"
            Case "phone" : p = "<path d=""M5 3h4l2 5-2.5 1.5a11 11 0 0 0 6 6L16 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 5a2 2 0 0 1 2-2""/>"
            Case "mail" : p = "<rect x=""3"" y=""5"" width=""18"" height=""14"" rx=""2""/><path d=""M3 7l9 6 9-6""/>"
            Case "pin" : p = "<path d=""M12 21s-7-6.2-7-12a7 7 0 0 1 14 0c0 5.8-7 12-7 12z""/><circle cx=""12"" cy=""9"" r=""2.5""/>"
            Case "whatsapp" : p = "<path d=""M3 21l1.6-4.7A8.5 8.5 0 1 1 8 19.6z""/><path d=""M9 9c0 3 3 6 6 6l1.2-1.6-2-1-1 .8a5 5 0 0 1-2.4-2.4l.8-1-1-2z""/>"
            Case "arrow" : p = "<path d=""M5 12h14M13 6l6 6-6 6""/>"
            Case "sparkle" : p = "<path d=""M12 3l1.8 5.2L19 10l-5.2 1.8L12 17l-1.8-5.2L5 10l5.2-1.8z""/><path d=""M19 16l.7 1.8 1.8.7-1.8.7L19 21l-.7-1.8-1.8-.7 1.8-.7z""/>"
            Case "close" : p = "<path d=""M6 6l12 12M18 6L6 18""/>"
            Case "menu" : p = "<path d=""M4 7h16M4 12h16M4 17h16""/>"
            Case "chevron" : p = "<path d=""M9 6l6 6-6 6""/>"
            Case Else : p = "<circle cx=""12"" cy=""12"" r=""8""/>"
        End Select
        Return "<svg class=""icon icon-" & key & """ viewBox=""0 0 24 24"" fill=""none"" stroke=""currentColor"" stroke-width=""1.5"" stroke-linecap=""round"" stroke-linejoin=""round"" aria-hidden=""true"">" & p & "</svg>"
    End Function

    ' ======================================================================
    '  Internals
    ' ======================================================================
    Private Function MapData(fileName As String) As String
        Return HttpContext.Current.Server.MapPath("~/App_Data/" & fileName)
    End Function

    Private Function ToInt(s As String) As Integer
        Dim n As Integer
        Integer.TryParse(s, NumberStyles.Integer, CultureInfo.InvariantCulture, n)
        Return n
    End Function

    Private Function Cached(Of TValue)(key As String, dependencies As String(), loader As Func(Of TValue)) As TValue
        Dim store = HttpRuntime.Cache
        Dim hit = store(key)
        If hit IsNot Nothing Then Return DirectCast(hit, TValue)
        Dim value = loader()
        Dim existing = dependencies.Where(Function(d) File.Exists(d) OrElse Directory.Exists(d)).ToArray()
        store.Insert(key, value, New CacheDependency(existing), System.Web.Caching.Cache.NoAbsoluteExpiration, TimeSpan.FromMinutes(30))
        Return value
    End Function

End Module
