<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <%-- HERO: editorial split, serif headline + photo collage with a rotating seal --%>
    <section class="hero">
        <div class="container hero__grid">
            <div class="hero__copy">
                <p class="kicker"><span class="kicker__line"></span><%: T("hero.eyebrow") %></p>
                <h1 class="hero__title">
                    <%: T("hero.title") %>
                    <em><%: T("hero.title2") %></em>
                </h1>
                <p class="hero__lead"><%: T("hero.lead") %></p>
                <div class="btn-row">
                    <a class="btn btn--plum" href="Contact.aspx"><%: T("hero.cta") %></a>
                    <a class="link-underline" href="Gallery.aspx"><%: T("gallery.viewall") %> <%= Icon("arrow") %></a>
                </div>
                <dl class="hero__facts">
                    <div><dt><%: T("hall.capacity.label") %></dt><dd><%: Num(Venue.WomenHallCapacity) %> <span><%: T("hall.capacity") %></span></dd></div>
                    <div><dt><%: T("facts.from") %></dt><dd><%: Num(Venue.StartingPrice) %> <span><%: T("facts.price.short") %></span></dd></div>
                    <div><dt><%: T("pricing.deposit") %></dt><dd><%: Venue.DepositPercent %>%</dd></div>
                </dl>
            </div>
            <div class="hero__collage">
                <figure class="hero__main"><img src="<%: Img("~/Content/images/hero.webp") %>" alt="<%: GalleryAt(2).Alt %>" /></figure>
                <figure class="hero__inset"><img src="<%: GalleryAt(5).Url %>" alt="<%: GalleryAt(5).Alt %>" /></figure>
                <div class="seal" aria-hidden="true">
                    <svg viewBox="0 0 120 120">
                        <defs><path id="sealPath" d="M60 60m-46 0a46 46 0 1 1 92 0a46 46 0 1 1-92 0" /></defs>
                        <text direction="ltr"><textPath href="#sealPath">IZDIHAR · WEDDING HALL · RIYADH ·</textPath></text>
                    </svg>
                    <span class="seal__rose"><%= Icon("sparkle") %></span>
                </div>
            </div>
        </div>
    </section>

    <%-- RIBBON --%>
    <div class="ribbon" aria-hidden="true">
        <div class="ribbon__track">
            <% For i As Integer = 1 To 3 %>
            <span><%: T("form.type.wedding") %></span><i>✿</i>
            <span><%: T("form.type.engagement") %></span><i>✿</i>
            <span><%: T("form.type.reception") %></span><i>✿</i>
            <span><%: T("cat.kosha") %></span><i>✿</i>
            <span><%: T("facts.halal") %></span><i>✿</i>
            <% Next %>
        </div>
    </div>

    <%-- INTRO: pull-quote --%>
    <section class="section intro">
        <div class="container intro__grid">
            <div class="intro__label reveal">
                <p class="kicker"><span class="kicker__line"></span><%: T("intro.eyebrow") %></p>
                <h2 class="title"><%: T("intro.title") %></h2>
            </div>
            <div class="intro__body reveal">
                <p class="pullquote"><%: T("intro.body") %></p>
                <p><%: T("intro.body2") %></p>
                <a class="link-underline" href="Halls.aspx"><%: T("intro.more") %> <%= Icon("arrow") %></a>
            </div>
        </div>
    </section>

    <%-- HALL: full-bleed image with overlapping card --%>
    <section class="hall-spread">
        <figure class="hall-spread__img reveal"><img src="<%: FeaturedHall().Cover.Url %>" alt="<%: FeaturedHall().Cover.Alt %>" loading="lazy" /></figure>
        <div class="container">
            <article class="hall-card reveal">
                <p class="kicker"><span class="kicker__line"></span><%: FeaturedHall().Section %></p>
                <h2 class="title"><%: FeaturedHall().Name %></h2>
                <p class="hall-card__tagline"><%: FeaturedHall().Tagline %></p>
                <p><%: FeaturedHall().Description %></p>
                <ul class="petal-list">
                    <asp:Repeater runat="server" ItemType="System.String" DataSource="<%# FeaturedHall().Highlights %>">
                        <ItemTemplate><li><%#: Item %></li></ItemTemplate>
                    </asp:Repeater>
                </ul>
                <div class="btn-row">
                    <a class="btn btn--plum" href="Contact.aspx?hall=<%: FeaturedHall().Id %>"><%: T("hall.cta") %></a>
                    <a class="link-underline" href="Halls.aspx"><%: T("hall.view") %> <%= Icon("arrow") %></a>
                </div>
            </article>
        </div>
    </section>

    <%-- SERVICES: numbered editorial index --%>
    <section class="section section--blush services-index">
        <div class="container">
            <header class="section-head reveal">
                <p class="kicker"><span class="kicker__line"></span><%: T("features.eyebrow") %></p>
                <h2 class="title"><%: T("features.title") %></h2>
                <p class="section-lead"><%: T("features.lead") %></p>
            </header>
            <ol class="index-list">
                <asp:Repeater runat="server" ItemType="FeatureItem" DataSource="<%# Venue.Features %>">
                    <ItemTemplate>
                        <li class="index-list__item reveal">
                            <span class="index-list__num"><%# (Container.ItemIndex + 1).ToString("00") %></span>
                            <span class="index-list__icon"><%# Icon(Item.Key) %></span>
                            <span class="index-list__text"><strong><%#: Item.Text %></strong><small><%#: Item.Detail %></small></span>
                        </li>
                    </ItemTemplate>
                </asp:Repeater>
            </ol>
            <p class="center"><a class="btn btn--outline" href="Services.aspx"><%: T("features.all") %></a></p>
        </div>
    </section>

    <%-- GALLERY: asymmetric magazine collage --%>
    <section class="section gallery-collage">
        <div class="container">
            <header class="section-head section-head--split reveal">
                <div>
                    <p class="kicker"><span class="kicker__line"></span><%: T("gallery.eyebrow") %></p>
                    <h2 class="title"><%: T("gallery.title") %></h2>
                </div>
                <a class="link-underline" href="Gallery.aspx"><%: T("gallery.viewall") %> (<%: Gallery().Count %>) <%= Icon("arrow") %></a>
            </header>
            <div class="collage">
                <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# GalleryTop(5) %>">
                    <ItemTemplate>
                        <a class="collage__item collage__item--<%# Container.ItemIndex + 1 %> reveal" href="<%#: Item.Url %>" data-lightbox="home" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                            <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                            <span class="collage__cap"><%#: Item.Caption %></span>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <%-- JOURNEY --%>
    <section class="section section--white journey">
        <div class="container">
            <header class="section-head section-head--center reveal">
                <p class="kicker kicker--center"><%: T("journey.eyebrow") %></p>
                <h2 class="title"><%: T("journey.title") %></h2>
            </header>
            <ol class="steps">
                <li class="reveal"><span class="steps__num" aria-hidden="true"></span><h3><%: T("journey.1.t") %></h3><p><%: T("journey.1.d") %></p></li>
                <li class="reveal"><span class="steps__num" aria-hidden="true"></span><h3><%: T("journey.2.t") %></h3><p><%: T("journey.2.d") %></p></li>
                <li class="reveal"><span class="steps__num" aria-hidden="true"></span><h3><%: T("journey.3.t") %></h3><p><%: T("journey.3.d") %></p></li>
                <li class="reveal"><span class="steps__num" aria-hidden="true"></span><h3><%: T("journey.4.t") %></h3><p><%: T("journey.4.d") %></p></li>
            </ol>
        </div>
    </section>

    <%-- CTA --%>
    <section class="cta">
        <div class="container cta__grid">
            <div class="cta__copy reveal">
                <p class="kicker kicker--light"><span class="kicker__line"></span><%: T("cta.eyebrow") %></p>
                <h2 class="title"><%: T("cta.title") %></h2>
                <p><%: T("cta.lead") %></p>
                <div class="btn-row">
                    <a class="btn btn--rose" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("cta.whatsapp") %></a>
                    <a class="btn btn--outline-light" href="<%: TelUrl() %>"><%= Icon("phone") %> <%: T("cta.call") %></a>
                </div>
            </div>
            <figure class="cta__img reveal"><img src="<%: GalleryAt(6).Url %>" alt="<%: GalleryAt(6).Alt %>" loading="lazy" /></figure>
        </div>
    </section>

</asp:Content>
