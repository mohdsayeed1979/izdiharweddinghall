<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <%-- HERO: full-screen, centred thin type, twinkling sparkles --%>
    <section class="hero">
        <div class="hero__bg" style="background-image:url('<%: Img("~/Content/images/hero.webp") %>')" role="img" aria-label="<%: GalleryAt(0).Alt %>"></div>
        <div class="hero__veil"></div>
        <div class="sparkles" aria-hidden="true"><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i></div>
        <div class="hero__content">
            <p class="label"><%: T("hero.eyebrow") %></p>
            <h1 class="hero__title"><span><%: T("hero.title") %></span> <em><%: T("hero.title2") %></em></h1>
            <p class="hero__lead"><%: T("hero.lead") %></p>
            <div class="btn-row btn-row--center">
                <a class="btn btn--ice" href="Contact.aspx"><%: T("hero.cta") %></a>
                <a class="btn btn--glass" href="Gallery.aspx"><%: T("gallery.viewall") %></a>
            </div>
        </div>
        <span class="hero__scroll" aria-hidden="true"></span>
    </section>

    <%-- STATS: glass panel --%>
    <section class="stats">
        <div class="container">
            <div class="stats__panel reveal">
                <div class="stat"><span class="stat__num"><%: Num(Venue.WomenHallCapacity) %></span><span class="stat__label"><%: T("facts.capacity") %></span></div>
                <div class="stat"><span class="stat__num"><%: Num(Venue.StartingPrice) %><sup><%: T("sar") %></sup></span><span class="stat__label"><%: T("facts.price") %></span></div>
                <div class="stat"><span class="stat__num"><%: Venue.DepositPercent %><sup>%</sup></span><span class="stat__label"><%: T("facts.deposit") %></span></div>
                <div class="stat"><span class="stat__num"><%: Venue.Features.Count %></span><span class="stat__label"><%: T("nav.services") %></span></div>
            </div>
        </div>
    </section>

    <%-- INTRO: split screen --%>
    <section class="section intro">
        <div class="container intro__grid">
            <div class="intro__copy reveal">
                <p class="label"><%: T("intro.eyebrow") %></p>
                <h2 class="h2"><%: T("intro.title") %></h2>
                <p class="lead"><%: T("intro.body") %></p>
                <p class="muted"><%: T("intro.body2") %></p>
                <a class="link-line" href="Halls.aspx"><%: T("intro.more") %> <%= Icon("arrow") %></a>
            </div>
            <div class="intro__media reveal">
                <figure class="glow-frame"><img src="<%: GalleryAt(1).Url %>" alt="<%: GalleryAt(1).Alt %>" loading="lazy" /></figure>
                <figure class="glow-frame glow-frame--small"><img src="<%: GalleryAt(6).Url %>" alt="<%: GalleryAt(6).Alt %>" loading="lazy" /></figure>
            </div>
        </div>
    </section>

    <%-- GALLERY STRIP: horizontal scroll --%>
    <section class="section section--tight strip-section" data-strip-wrap>
        <div class="container strip-head">
            <div>
                <p class="label"><%: T("gallery.eyebrow") %></p>
                <h2 class="h2"><%: T("gallery.title") %></h2>
            </div>
            <div class="strip-nav">
                <button type="button" class="round-btn" data-strip-prev aria-label="<%: T("gallery.prev") %>"><%= Icon("chevron") %></button>
                <button type="button" class="round-btn round-btn--next" data-strip-next aria-label="<%: T("gallery.next") %>"><%= Icon("chevron") %></button>
            </div>
        </div>
        <div class="strip" data-strip>
            <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Gallery() %>">
                <ItemTemplate>
                    <a class="strip__item sheen" href="<%#: Item.Url %>" data-lightbox="home" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                        <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                        <span class="strip__cap"><span><%# (Container.ItemIndex + 1).ToString("00") %></span> <%#: Item.Caption %></span>
                    </a>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <%-- SERVICES: bento grid --%>
    <section class="section">
        <div class="container">
            <header class="head-row reveal">
                <div>
                    <p class="label"><%: T("features.eyebrow") %></p>
                    <h2 class="h2"><%: T("features.title") %></h2>
                </div>
                <p class="muted head-row__lead"><%: T("features.lead") %></p>
            </header>
            <div class="bento">
                <a class="bento__hero sheen reveal" href="Halls.aspx" style="background-image:url('<%: GalleryAt(7).Url %>')">
                    <span class="bento__hero-copy">
                        <span class="label"><%: FeaturedHall().Section %></span>
                        <strong><%: FeaturedHall().Name %></strong>
                        <span><%: Num(FeaturedHall().Capacity) %> <%: T("hall.capacity") %> <%= Icon("arrow") %></span>
                    </span>
                </a>
                <asp:Repeater runat="server" ItemType="FeatureItem" DataSource="<%# Venue.Features %>">
                    <ItemTemplate>
                        <div class="glass-card reveal">
                            <span class="glass-card__icon"><%# Icon(Item.Key) %></span>
                            <h3><%#: Item.Text %></h3>
                            <p><%#: Item.Detail %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <%-- JOURNEY: vertical glowing timeline --%>
    <section class="section section--graphite">
        <div class="container timeline-wrap">
            <header class="reveal">
                <p class="label"><%: T("journey.eyebrow") %></p>
                <h2 class="h2"><%: T("journey.title") %></h2>
                <a class="btn btn--ice" href="Contact.aspx"><%: T("hero.cta") %></a>
            </header>
            <ol class="timeline">
                <li class="reveal"><span class="timeline__dot" aria-hidden="true"></span><h3><%: T("journey.1.t") %></h3><p><%: T("journey.1.d") %></p></li>
                <li class="reveal"><span class="timeline__dot" aria-hidden="true"></span><h3><%: T("journey.2.t") %></h3><p><%: T("journey.2.d") %></p></li>
                <li class="reveal"><span class="timeline__dot" aria-hidden="true"></span><h3><%: T("journey.3.t") %></h3><p><%: T("journey.3.d") %></p></li>
                <li class="reveal"><span class="timeline__dot" aria-hidden="true"></span><h3><%: T("journey.4.t") %></h3><p><%: T("journey.4.d") %></p></li>
            </ol>
        </div>
    </section>

    <%-- CTA --%>
    <section class="cta">
        <div class="cta__bg" style="background-image:url('<%: GalleryAt(2).Url %>')" aria-hidden="true"></div>
        <div class="container cta__inner reveal">
            <p class="label"><%: T("cta.eyebrow") %></p>
            <h2 class="cta__title"><%: T("cta.title") %></h2>
            <p class="muted"><%: T("cta.lead") %></p>
            <div class="btn-row btn-row--center">
                <a class="btn btn--ice" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("cta.whatsapp") %></a>
                <a class="btn btn--glass" href="<%: TelUrl() %>"><%= Icon("phone") %> <%: T("cta.call") %></a>
            </div>
        </div>
    </section>

</asp:Content>
