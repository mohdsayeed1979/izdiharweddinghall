<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <%-- HERO: full-bleed cinematic photo, Najdi arch window, quick facts --%>
    <section class="hero">
        <div class="hero__bg" style="background-image:url('<%: Img("~/Content/images/hero.webp") %>')" role="img" aria-label="<%: GalleryAt(7).Alt %>"></div>
        <div class="hero__shade"></div>
        <div class="container hero__inner">
            <div class="hero__copy">
                <p class="eyebrow eyebrow--light"><%: T("hero.eyebrow") %></p>
                <h1 class="hero__title">
                    <span><%: T("hero.title") %></span>
                    <span class="hero__title-accent"><%: T("hero.title2") %></span>
                </h1>
                <p class="hero__lead"><%: T("hero.lead") %></p>
                <div class="hero__actions">
                    <a class="btn btn--tan" href="Contact.aspx"><%: T("hero.cta") %></a>
                    <a class="btn btn--ghost" href="Halls.aspx"><%: T("hero.cta2") %> <%= Icon("arrow") %></a>
                </div>
            </div>
            <figure class="hero__arch" aria-hidden="true">
                <img src="<%: GalleryAt(0).Url %>" alt="" />
            </figure>
        </div>
        <div class="hero__facts">
            <div class="container hero__facts-inner">
                <div class="fact">
                    <span class="fact__num"><%: Num(Venue.WomenHallCapacity) %></span>
                    <span class="fact__label"><%: T("facts.capacity") %></span>
                </div>
                <span class="fact__sep" aria-hidden="true"></span>
                <div class="fact">
                    <span class="fact__num"><small><%: T("facts.from") %></small> <%: Num(Venue.StartingPrice) %></span>
                    <span class="fact__label"><%: T("facts.price.short") %></span>
                </div>
                <span class="fact__sep" aria-hidden="true"></span>
                <div class="fact">
                    <span class="fact__num"><%: Venue.DepositPercent %>%</span>
                    <span class="fact__label"><%: T("facts.deposit") %></span>
                </div>
                <span class="fact__sep" aria-hidden="true"></span>
                <div class="fact">
                    <span class="fact__num fact__num--icon"><%= Icon("halal") %></span>
                    <span class="fact__label"><%: T("facts.halal") %></span>
                </div>
            </div>
        </div>
    </section>

    <%-- INTRO: arch windows composition --%>
    <section class="section intro">
        <div class="container intro__grid">
            <div class="intro__art reveal">
                <div class="arch arch--tall"><img src="<%: GalleryAt(1).Url %>" alt="<%: GalleryAt(1).Alt %>" loading="lazy" /></div>
                <div class="arch arch--small"><img src="<%: GalleryAt(5).Url %>" alt="<%: GalleryAt(5).Alt %>" loading="lazy" /></div>
                <div class="intro__stamp" aria-hidden="true"><span><%: Num(Venue.WomenHallCapacity) %></span><small><%: T("hall.capacity") %></small></div>
            </div>
            <div class="intro__copy reveal">
                <p class="eyebrow"><%: T("intro.eyebrow") %></p>
                <h2 class="section-title"><%: T("intro.title") %></h2>
                <div class="ornament" aria-hidden="true"></div>
                <p class="lead"><%: T("intro.body") %></p>
                <p><%: T("intro.body2") %></p>
                <a class="link-arrow" href="Halls.aspx"><%: T("intro.more") %> <%= Icon("arrow") %></a>
            </div>
        </div>
    </section>

    <%-- FEATURES: diamond icons on deep emerald --%>
    <section class="section section--deep features">
        <div class="pattern-najdi" aria-hidden="true"></div>
        <div class="container">
            <header class="section-head section-head--center reveal">
                <p class="eyebrow eyebrow--light"><%: T("features.eyebrow") %></p>
                <h2 class="section-title"><%: T("features.title") %></h2>
                <p class="section-lead"><%: T("features.lead") %></p>
            </header>
            <div class="feature-grid">
                <asp:Repeater runat="server" ItemType="FeatureItem" DataSource="<%# Venue.Features %>">
                    <ItemTemplate>
                        <div class="feature reveal">
                            <span class="feature__icon"><%# Icon(Item.Key) %></span>
                            <h3 class="feature__title"><%#: Item.Text %></h3>
                            <p class="feature__text"><%#: Item.Detail %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <p class="center"><a class="btn btn--outline-light" href="Services.aspx"><%: T("features.all") %></a></p>
        </div>
    </section>

    <%-- FEATURED HALL --%>
    <section class="section hall-feature">
        <div class="container hall-feature__grid">
            <div class="hall-feature__media reveal">
                <div class="arch arch--wide"><img src="<%: FeaturedHall().Cover.Url %>" alt="<%: FeaturedHall().Cover.Alt %>" loading="lazy" /></div>
            </div>
            <div class="hall-feature__copy reveal">
                <p class="eyebrow"><%: T("halls.eyebrow") %></p>
                <h2 class="section-title"><%: FeaturedHall().Name %></h2>
                <p class="hall-feature__tagline"><%: FeaturedHall().Tagline %></p>
                <p><%: FeaturedHall().Description %></p>
                <dl class="stat-row">
                    <div><dt><%: T("hall.capacity.label") %></dt><dd><%: Num(FeaturedHall().Capacity) %> <small><%: T("hall.capacity") %></small></dd></div>
                    <div><dt><%: T("hall.section") %></dt><dd class="stat-row__text"><%: FeaturedHall().Section %></dd></div>
                    <div><dt><%: T("hall.from") %></dt><dd><%: Num(Venue.StartingPrice) %> <small><%: T("facts.price.short") %></small></dd></div>
                </dl>
                <div class="btn-row">
                    <a class="btn btn--emerald" href="Halls.aspx"><%: T("hall.view") %></a>
                    <a class="btn btn--line" href="Contact.aspx?hall=<%: FeaturedHall().Id %>"><%: T("hall.cta") %></a>
                </div>
            </div>
        </div>
    </section>

    <%-- GALLERY PREVIEW: a colonnade of arches --%>
    <section class="section section--sand gallery-preview">
        <div class="container">
            <header class="section-head reveal">
                <p class="eyebrow"><%: T("gallery.eyebrow") %></p>
                <h2 class="section-title"><%: T("gallery.title") %></h2>
            </header>
            <div class="colonnade">
                <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# GalleryTop(5) %>">
                    <ItemTemplate>
                        <a class="colonnade__item reveal" href="<%#: Item.Url %>" data-lightbox="home" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                            <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                            <span class="colonnade__cap"><%#: Item.Caption %></span>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <p class="center"><a class="btn btn--emerald" href="Gallery.aspx"><%: T("gallery.viewall") %> (<%: Gallery().Count %>)</a></p>
        </div>
    </section>

    <%-- JOURNEY --%>
    <section class="section journey">
        <div class="container">
            <header class="section-head section-head--center reveal">
                <p class="eyebrow"><%: T("journey.eyebrow") %></p>
                <h2 class="section-title"><%: T("journey.title") %></h2>
            </header>
            <ol class="journey__steps">
                <li class="reveal"><span class="journey__num" aria-hidden="true"></span><h3><%: T("journey.1.t") %></h3><p><%: T("journey.1.d") %></p></li>
                <li class="reveal"><span class="journey__num" aria-hidden="true"></span><h3><%: T("journey.2.t") %></h3><p><%: T("journey.2.d") %></p></li>
                <li class="reveal"><span class="journey__num" aria-hidden="true"></span><h3><%: T("journey.3.t") %></h3><p><%: T("journey.3.d") %></p></li>
                <li class="reveal"><span class="journey__num" aria-hidden="true"></span><h3><%: T("journey.4.t") %></h3><p><%: T("journey.4.d") %></p></li>
            </ol>
        </div>
    </section>

    <%-- CTA --%>
    <section class="cta-band">
        <div class="cta-band__bg" style="background-image:url('<%: GalleryAt(7).Url %>')" aria-hidden="true"></div>
        <div class="container cta-band__inner reveal">
            <p class="eyebrow eyebrow--light"><%: T("cta.eyebrow") %></p>
            <h2 class="section-title"><%: T("cta.title") %></h2>
            <p class="section-lead"><%: T("cta.lead") %></p>
            <div class="btn-row btn-row--center">
                <a class="btn btn--tan" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("cta.whatsapp") %></a>
                <a class="btn btn--ghost" href="<%: TelUrl() %>"><%= Icon("phone") %> <%: T("cta.call") %></a>
            </div>
        </div>
    </section>

</asp:Content>
