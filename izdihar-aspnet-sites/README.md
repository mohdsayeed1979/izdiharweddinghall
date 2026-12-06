# Izdihar Wedding Hall — three ASP.NET designs

Three complete, bilingual (Arabic / English) websites for Izdihar Wedding Hall, Riyadh.
They share the same content and features but each has its own look, colours, fonts and layout.

| Folder | Design | Look |
|--------|--------|------|
| `Site1-NajdiNight` | **Najdi Night** | Deep emerald night, mudbrick tan and sand. Najdi arches, triangle friezes, cinematic hero. |
| `Site2-TaifRose` | **Taif Rose** | Light blush paper, plum and deep rose. Editorial magazine layout, rotating seal, collages. |
| `Site3-CrystalNoir` | **Royal Cream** (redesigned) | Cream, deep navy and gold in the style of leylaty.com.sa. Thin serif headings, full-width photo bands, FAQ, About Us page. |

Each site has the same pages: Home (`Default.aspx`), Halls, Gallery, Services and Book & Contact.
Site 3 also has an About Us page (`About.aspx`) about the owner, Abdulrahman bin Abdullah Almousa & Sons Co.
(Almousa Holding). Its facts come from the company's LinkedIn page and can be edited in `App_Data\strings.xml` (keys `about.*`).
Site 3's photos are the same hall photos upscaled to 2560px; replace them with real high-resolution photos when available
(same file names).
Site 3 also has **Dining** (`Dining.aspx`) and **Events** (`Events.aspx`) pages, opened from the home cards, the top buttons and the menu.
The home page plays a full-screen background video, `Content\video\izdihar-hero.webm` (about 9 MB, VP9). It was made from the real hall
photos; replace it with your own film (same file name, WebM) when you have one. The hall photo stays as the poster if a browser cannot play it.
The food and occasion pictures in `Content\stock\` are free-licence stock photos (CC0 / CC BY / CC BY-SA), marked on the pages as
illustrative. Their sources and licences are listed in `Content\stock\CREDITS.txt`; keep that file while they are used, and replace any
picture with a real photo of Izdihar using the same file name. If full IIS does not play the video, add a `.webm` (`video/webm`) MIME type.
Arabic is the default language (right-to-left); the `EN` / `ع` button switches language and remembers it.

Research, palettes and sources: see [RESEARCH-AND-DIRECTIONS.md](RESEARCH-AND-DIRECTIONS.md).

## Technology

- ASP.NET Web Forms **Web Site** project, VB.NET, .NET Framework 4.8.
- No database and no NuGet packages. Content lives in XML files and picture folders.
- Fonts load from Google Fonts. Everything else is local.

## Open and run in Visual Studio 2019

1. Open Visual Studio 2019.
2. **File > Open > Web Site...**, choose **File System**, and select one site folder,
   for example `izdihar-aspnet-sites\Site3-CrystalNoir`.
3. If asked, choose **.NET Framework 4.8** (install the 4.8 targeting pack if it is missing).
4. Right-click `Default.aspx` > **Set As Start Page**, then press **F5** (or Ctrl+F5).

Each site is independent, so open them one at a time (or in three Visual Studio windows).

## Open all three sites from other devices on the network

The `lan` folder runs all three sites together on IIS Express, reachable from phones and PCs on the
same network (no Visual Studio needed):

| Site | Port | Address (PC IP 192.168.1.14) |
|------|------|------------------------------|
| Najdi Night | 52341 | http://192.168.1.14:52341/ |
| Taif Rose | 52342 | http://192.168.1.14:52342/ |
| Crystal Noir | 52343 | http://192.168.1.14:52343/ |

1. **Once only:** double-click `lan\1-Setup-LAN-once.cmd` and click **Yes** on the admin prompt.
   It reserves the three URLs (`netsh http add urlacl`) and opens TCP 52341-52343 in Windows Firewall
   for Domain and Private networks.
2. **Every time:** double-click `lan\2-Start-Sites.cmd`. It prints the addresses for this PC's current IP.
3. To stop: `lan\3-Stop-Sites.cmd`.

If the PC's IP changes, the start script shows the new addresses automatically.

## Adding or changing content (no code needed)

All content is in each site's `App_Data` folder and `Content` folder. Changes appear on the next page
load; no rebuild is needed. To update all three sites, make the same change in each site
(the master copies are in `_source-content`).

### Add gallery pictures
Drop `.webp`, `.jpg` or `.png` files into `Content\gallery\`. They appear on the Gallery page
automatically, sorted by file name. Optionally add a caption, description and category in
`App_Data\gallery.xml` (instructions are at the top of that file).

### Add a hall
1. Add a `<hall>` block to `App_Data\halls.xml` (instructions are at the top of that file).
2. Create the folder `Content\halls\<hall-id>\` and put the hall's pictures in it.
   The first picture (by file name) is the cover, so name them `01-...`, `02-...` and so on.

The new hall appears on the Halls page, the home page and in the booking form's hall list.

### Change text
Every label and sentence is in `App_Data\strings.xml`, with an `ar` and an `en` version.
Venue facts (phone, email, capacity, price, deposit, map link, services list) are in `App_Data\venue.xml`.

### Change the home page hero picture
Replace `Content\images\hero.webp` (keep the same file name).

## Booking enquiries

The Book & Contact form checks the input, then saves each enquiry to `App_Data\enquiries.xml`
(created on the first enquiry; the web server never serves files from `App_Data`). The thank-you
screen shows a reference number and a button to send the same details on WhatsApp.

To also receive each enquiry by email, open `web.config`:

1. Set `<add key="Enquiry.EmailEnabled" value="true" />` and the `Enquiry.EmailTo` address.
2. Fill in the commented `<smtp>` example under `<system.net>` with your mail provider's details.

## Publishing to IIS

In Visual Studio: **Build > Publish Web Site**, or copy the site folder to the server. Give the
application pool identity write permission on `App_Data` so enquiries can be saved.

## Notes and assumptions

- Only verified facts from the original site are used: ladies' hall for 350 guests, from SAR 350 per
  guest, 25% deposit, phone/WhatsApp +966 56 229 1852, holidayinnriyadh@gmail.com, and the listed services.
  No reviews, menus or packages were invented.
- The original photos `01` and `05` were identical, so 8 unique photos are used.
- Hall name ("The Grand Ladies' Hall") and short taglines are descriptive copy written for these designs;
  edit them in `halls.xml` / `strings.xml` if you prefer different wording.
- `_shared-code` holds the VB.NET code and scripts that are identical in all three sites;
  `_source-content` holds the master content and pictures.
- Files are saved as UTF-8 with BOM so Arabic text compiles correctly. Keep that encoding when editing
  (Visual Studio does this by default).
