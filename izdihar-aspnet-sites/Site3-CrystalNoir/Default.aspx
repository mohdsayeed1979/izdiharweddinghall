<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <%-- HERO: full-bleed photo (Content/images/hero.webp) --%>
    <section class="hero hero--home">
        <img class="hero__img" src="<%: Img("~/Content/images/hero.webp") %>" alt="<%: GalleryAt(1).Alt %>" fetchpriority="high" />
        <%-- Background film (Content/video/). Replace the file to change it; the photo above shows until it loads. --%>
        <video class="hero__video" id="heroVideo" autoplay muted loop playsinline preload="metadata" poster="<%: Img("~/Content/images/hero.webp") %>" aria-label="<%: T("video.label") %>">
            <source src="<%: Img("~/Content/video/izdihar-hero.webm") %>" type="video/webm" />
        </video>
        <button type="button" class="video-toggle" id="heroVideoToggle" aria-label="<%: T("video.pause") %>" data-l-play="<%: T("video.play") %>" data-l-pause="<%: T("video.pause") %>">
            <svg class="i-pause" viewBox="0 0 14 14" aria-hidden="true"><rect x="2" y="1" width="3.5" height="12" /><rect x="8.5" y="1" width="3.5" height="12" /></svg>
            <svg class="i-play" viewBox="0 0 14 14" aria-hidden="true"><path d="M3 1l10 6-10 6z" /></svg>
        </button>
        <div class="hero__copy hero__copy--bottom">
            <h1 class="sr-only"><%: Venue.Name %></h1>
            <p class="hero__eyebrow"><%: T("hero.eyebrow") %></p>
            <p class="hero__sub"><%: T("hero.lead") %></p>
        </div>
    </section>

    <%-- INTRO + THREE PILLARS --%>
    <section class="sec">
        <div class="wrap">
            <header class="center reveal">
                <h2 class="display"><%: T("intro.title") %></h2>
                <p class="display display--sub"><%: T("intro.title2") %></p>
                <span class="rule"></span>
            </header>
            <div class="pillars">
                <article class="pillar reveal">
                    <a href="Events.aspx" class="pillar__img"><img src="<%: GalleryAt(7).Url %>" alt="<%: GalleryAt(7).Alt %>" loading="lazy" /></a>
                    <p class="eyebrow"><%: T("p1.eyebrow") %></p>
                    <h3 class="pillar__title"><%: T("p1.title") %></h3>
                    <p><%: T("p1.body") %></p>
                    <a class="more" href="Events.aspx"><%: T("more") %></a>
                </article>
                <article class="pillar reveal">
                    <a href="Halls.aspx" class="pillar__img"><img src="<%: GalleryAt(0).Url %>" alt="<%: GalleryAt(0).Alt %>" loading="lazy" /></a>
                    <p class="eyebrow"><%: T("p2b.eyebrow") %></p>
                    <h3 class="pillar__title"><%: T("p2b.title") %></h3>
                    <p><%: T("p2b.body") %></p>
                    <a class="more" href="Halls.aspx"><%: T("more") %></a>
                </article>
                <article class="pillar reveal">
                    <a href="Dining.aspx" class="pillar__img"><img src="<%: Img("~/Content/stock/dinner.jpg") %>" alt="<%: T("d2.t") %>" loading="lazy" /></a>
                    <p class="eyebrow"><%: T("p3.eyebrow") %></p>
                    <h3 class="pillar__title"><%: T("p3.title") %></h3>
                    <p><%: T("p3.body") %></p>
                    <a class="more" href="Dining.aspx"><%: T("more") %></a>
                </article>
            </div>
        </div>
    </section>

    <%-- PROMISE: photo band --%>
    <section class="band">
        <img class="band__img" src="<%: GalleryAt(2).Url %>" alt="" loading="lazy" />
        <div class="wrap wrap--narrow band__copy reveal">
            <p class="eyebrow eyebrow--light"><%: T("promise.eyebrow") %></p>
            <p class="band__text"><%: T("promise.text") %></p>
        </div>
    </section>

    <%-- FEATURED HALL (from App_Data/halls.xml) --%>
    <asp:Repeater runat="server" ItemType="HallItem" DataSource="<%# New List(Of HallItem) From {FeaturedHall()} %>">
        <ItemTemplate>
            <section class="sec">
                <div class="wrap split">
                    <a class="split__img reveal" href="Halls.aspx#<%#: Item.Id %>"><img src="<%#: Item.Cover.Url %>" alt="<%#: Item.Cover.Alt %>" loading="lazy" /></a>
                    <div class="split__copy reveal">
                        <p class="eyebrow"><%: T("hall.eyebrow") %> · <%#: Item.Section %></p>
                        <h2 class="display display--left"><%#: Item.Name %></h2>
                        <span class="rule rule--start"></span>
                        <p class="lead"><%#: Item.Description %></p>
                        <dl class="facts">
                            <div><dt><%: T("hall.capacity.label") %></dt><dd><%#: Num(Item.Capacity) %> <small><%: T("hall.capacity") %></small></dd></div>
                            <div><dt><%: T("facts.from") %></dt><dd><%: Num(Venue.StartingPrice) %> <small><%: T("facts.price.short") %></small></dd></div>
                            <div><dt><%: T("pricing.deposit") %></dt><dd><%: Venue.DepositPercent %>%</dd></div>
                        </dl>
                        <div class="btns">
                            <a class="btn btn--gold" href="Contact.aspx?hall=<%#: Item.Id %>"><%: T("hall.cta") %></a>
                            <a class="btn btn--line" href="Halls.aspx#<%#: Item.Id %>"><%: T("hall.view") %></a>
                        </div>
                    </div>
                </div>
            </section>
        </ItemTemplate>
    </asp:Repeater>

    <%-- PHOTO STRIP --%>
    <section class="sec sec--flush" data-strip-wrap>
        <div class="wrap strip-head">
            <h2 class="display display--left"><%: T("strip.title") %></h2>
            <div class="arrows">
                <button type="button" data-strip-prev aria-label="<%: T("gallery.prev") %>"><%= Icon("arrow") %></button>
                <button type="button" data-strip-next aria-label="<%: T("gallery.next") %>"><%= Icon("arrow") %></button>
            </div>
        </div>
        <div class="strip" data-strip>
            <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Gallery() %>">
                <ItemTemplate>
                    <a class="strip__item" href="<%#: Item.Url %>" data-lightbox="home" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                        <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                    </a>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <div class="wrap center strip-foot"><a class="more" href="Gallery.aspx"><%: T("gallery.viewall") %></a></div>
    </section>

    <%-- SERVICES: quiet text columns (App_Data/venue.xml) --%>
    <section class="sec sec--tint">
        <div class="wrap">
            <header class="center reveal">
                <h2 class="display"><%: T("svc.title") %></h2>
                <span class="rule"></span>
                <p class="center-lead"><%: T("svc.lead") %></p>
            </header>
            <div class="svc">
                <asp:Repeater runat="server" ItemType="System.String" DataSource='<%# New String() {"celebration", "comfort", "stay"} %>'>
                    <ItemTemplate>
                        <div class="svc__col reveal">
                            <p class="eyebrow"><%#: T("group." & Item) %></p>
                            <ul>
                                <asp:Repeater runat="server" ItemType="FeatureItem" DataSource="<%# FeaturesIn(Item) %>">
                                    <ItemTemplate><li><strong><%#: Item.Text %></strong><span><%#: Item.Detail %></span></li></ItemTemplate>
                                </asp:Repeater>
                            </ul>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <%-- OWNER --%>
    <section class="navy">
        <div class="wrap wrap--narrow center reveal">
            <p class="eyebrow"><%: T("owner.eyebrow") %></p>
            <p class="navy__text"><%: T("owner.teaser") %></p>
            <span class="rule"></span>
            <a class="more more--light" href="About.aspx"><%: T("owner.more") %></a>
        </div>
    </section>

    <%-- CTA BAND --%>
    <section class="band band--cta">
        <img class="band__img" src="<%: GalleryAt(4).Url %>" alt="" loading="lazy" />
        <div class="wrap band__copy reveal">
            <h2 class="band__title"><%: T("cta.title") %></h2>
            <div class="btns btns--center">
                <a class="btn btn--gold" href="Contact.aspx"><%: T("cta.enquire") %></a>
                <a class="btn btn--navy" href="<%: TelUrl() %>"><%: T("cta.callme") %></a>
            </div>
        </div>
    </section>

    <%-- FAQ --%>
    <section class="sec">
        <div class="wrap wrap--narrow">
            <header class="center reveal">
                <h2 class="display"><%: T("faq.title") %></h2>
                <span class="rule"></span>
            </header>
            <div class="faq">
                <asp:Repeater runat="server" ItemType="System.Int32" DataSource='<%# Enumerable.Range(1, 8) %>'>
                    <ItemTemplate>
                        <details <%# If(Item = 1, "open", "") %>>
                            <summary><%#: T("faq." & Item & ".q") %></summary>
                            <p><%#: T("faq." & Item & ".a") %></p>
                        </details>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <script>
        (function () {
            var v = document.getElementById("heroVideo"), b = document.getElementById("heroVideoToggle");
            if (!v || !b) return;
            if (window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches) { v.removeAttribute("autoplay"); v.pause(); b.classList.add("is-paused"); }
            b.addEventListener("click", function () {
                if (v.paused) { v.play(); b.classList.remove("is-paused"); b.setAttribute("aria-label", b.getAttribute("data-l-pause")); }
                else { v.pause(); b.classList.add("is-paused"); b.setAttribute("aria-label", b.getAttribute("data-l-play")); }
            });
        })();
    </script>

</asp:Content>
