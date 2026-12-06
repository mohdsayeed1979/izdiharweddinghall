<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Events.aspx.vb" Inherits="EventsPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero hero--page">
        <img class="hero__img" src="<%: GalleryAt(1).Url %>" alt="" fetchpriority="high" />
        <div class="hero__copy">
            <p class="hero__eyebrow"><%: T("events.eyebrow") %></p>
            <h1 class="hero__title"><%: T("nav.events") %></h1>
        </div>
    </section>

    <section class="sec">
        <div class="wrap wrap--narrow center reveal">
            <h2 class="display"><%: T("events.title") %></h2>
            <span class="rule"></span>
            <p class="center-lead" style="max-width:720px;font-style:italic"><%: T("events.body") %></p>
            <p class="display display--sub" style="margin-top:2.2rem"><%: T("events.plan") %></p>
            <div class="btns btns--center" style="margin-top:1rem">
                <a class="btn btn--gold" href="Contact.aspx"><%: T("cta.enquire") %></a>
                <a class="btn btn--navy" href="<%: TelUrl() %>"><%: T("cta.callme") %></a>
            </div>
        </div>
    </section>

    <%-- Occasion cards (photos: Content/stock/ and the hall gallery) --%>
    <section class="sec">
        <div class="wrap cards2">
            <article class="card2 reveal">
                <a class="card2__img" href="Halls.aspx"><img src="<%: GalleryAt(7).Url %>" alt="<%: GalleryAt(7).Alt %>" loading="lazy" /></a>
                <h3 class="card2__title"><%: T("e1.t") %></h3>
                <p><%: T("e1.d") %></p>
                <a class="more" href="Halls.aspx"><%: T("more") %></a>
            </article>
            <article class="card2 reveal">
                <a class="card2__img" href="Contact.aspx"><img src="<%: Img("~/Content/stock/milkah.jpg") %>" alt="<%: T("e2.t") %>" loading="lazy" /></a>
                <h3 class="card2__title"><%: T("e2.t") %></h3>
                <p><%: T("e2.d") %></p>
                <a class="more" href="Contact.aspx"><%: T("more") %></a>
            </article>
            <article class="card2 reveal">
                <a class="card2__img" href="Contact.aspx"><img src="<%: Img("~/Content/stock/reception.jpg") %>" alt="<%: T("e3.t") %>" loading="lazy" /></a>
                <h3 class="card2__title"><%: T("e3.t") %></h3>
                <p><%: T("e3.d") %></p>
                <a class="more" href="Contact.aspx"><%: T("more") %></a>
            </article>
            <article class="card2 reveal">
                <a class="card2__img" href="Contact.aspx"><img src="<%: Img("~/Content/stock/celebration.jpg") %>" alt="<%: T("e4.t") %>" loading="lazy" /></a>
                <h3 class="card2__title"><%: T("e4.t") %></h3>
                <p><%: T("e4.d") %></p>
                <a class="more" href="Contact.aspx"><%: T("more") %></a>
            </article>
        </div>
    </section>

    <%-- OUR HALL: real photos of Izdihar --%>
    <section class="navy navy--venue" data-strip-wrap>
        <div class="wrap center reveal">
            <h2 class="band__title"><%: T("events.venue.title") %></h2>
            <span class="rule"></span>
        </div>
        <div class="strip strip--venue" data-strip>
            <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Gallery() %>">
                <ItemTemplate>
                    <a class="strip__item" href="<%#: Item.Url %>" data-lightbox="venue" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                        <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                    </a>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <div class="wrap venue-foot">
            <div>
                <p class="eyebrow"><%: Num(FeaturedHall().Capacity) %> <%: T("hall.capacity") %> · <%: FeaturedHall().Section %></p>
                <p class="venue-name"><%: FeaturedHall().Name %></p>
            </div>
            <div class="arrows arrows--light">
                <button type="button" data-strip-prev aria-label="<%: T("gallery.prev") %>"><%= Icon("arrow") %></button>
                <button type="button" data-strip-next aria-label="<%: T("gallery.next") %>"><%= Icon("arrow") %></button>
            </div>
        </div>
        <p class="wrap source-note source-note--light"><%: T("events.photos") %></p>
    </section>

    <section class="band band--cta">
        <img class="band__img" src="<%: GalleryAt(4).Url %>" alt="" loading="lazy" />
        <div class="wrap band__copy reveal">
            <h2 class="band__title"><%: T("cta.title") %></h2>
            <div class="btns btns--center">
                <a class="btn btn--gold" href="Contact.aspx"><%: T("cta.enquire") %></a>
                <a class="btn btn--navy" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%: T("contact.whatsapp") %></a>
            </div>
        </div>
    </section>

</asp:Content>
