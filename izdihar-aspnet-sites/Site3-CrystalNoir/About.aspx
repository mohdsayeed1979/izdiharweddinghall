<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="About.aspx.vb" Inherits="AboutPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero hero--page">
        <img class="hero__img" src="<%: GalleryAt(7).Url %>" alt="<%: GalleryAt(7).Alt %>" fetchpriority="high" />
        <div class="hero__copy">
            <p class="hero__eyebrow"><%: Venue.Name %></p>
            <h1 class="hero__title"><%: T("about.title") %></h1>
        </div>
    </section>

    <%-- INTRO --%>
    <section class="sec">
        <div class="wrap wrap--narrow center reveal">
            <p class="intro-text"><%: T("about.lead") %></p>
            <span class="rule"></span>
            <p class="intro-small"><%: T("about.lead2") %></p>
        </div>
    </section>

    <%-- VISION --%>
    <section class="navy">
        <div class="wrap wrap--narrow center reveal">
            <p class="eyebrow"><%: T("about.vision.eyebrow") %></p>
            <p class="navy__text"><%: T("about.vision") %></p>
        </div>
    </section>

    <%-- OWNER (facts from Almousa Holding's LinkedIn page; edit in App_Data/strings.xml) --%>
    <section class="sec">
        <div class="wrap">
            <div class="owner-card">
                <div class="reveal">
                    <p class="eyebrow"><%: T("about.owner.eyebrow") %></p>
                    <h2 class="owner-name"><%: T("about.owner.name") %></h2>
                    <p class="owner-alias"><%: T("about.owner.alias") %></p>
                    <span class="rule rule--start"></span>
                    <p class="lead"><%: T("about.owner.body") %></p>
                </div>
                <div class="reveal">
                    <div class="stats">
                        <div><span class="num">1970</span><span class="lbl"><%: T("about.fact.year") %></span></div>
                        <div><span class="num"><%: T("about.fact.hq.v") %></span><span class="lbl"><%: T("about.fact.hq") %> · <%: T("about.fact.hq.d") %></span></div>
                        <div><span class="num">5</span><span class="lbl"><%: T("about.fact.sectors") %></span></div>
                    </div>
                </div>
            </div>

            <h3 class="eyebrow center" style="margin-top:4.5rem"><%: T("about.sectors.title") %></h3>
            <ul class="sectors reveal">
                <li><span>01</span><%: T("sector.realestate") %></li>
                <li><span>02</span><%: T("sector.hospitality") %></li>
                <li><span>03</span><%: T("sector.construction") %></li>
                <li><span>04</span><%: T("sector.it") %></li>
                <li><span>05</span><%: T("sector.investment") %></li>
            </ul>
            <p class="source-note center"><%: T("about.source") %></p>
        </div>
    </section>

    <%-- MOTTO --%>
    <section class="band">
        <img class="band__img" src="<%: GalleryAt(0).Url %>" alt="" loading="lazy" />
        <div class="wrap band__copy reveal">
            <p class="eyebrow eyebrow--light"><%: T("about.motto.eyebrow") %></p>
            <p class="motto"><%: T("about.motto") %></p>
            <span class="rule"></span>
            <p class="band__note"><%: T("about.motto.note") %></p>
        </div>
    </section>

    <%-- THE HALL TODAY --%>
    <asp:Repeater runat="server" ItemType="HallItem" DataSource="<%# New List(Of HallItem) From {FeaturedHall()} %>">
        <ItemTemplate>
            <section class="sec">
                <div class="wrap split split--rev">
                    <a class="split__img reveal" href="Halls.aspx#<%#: Item.Id %>"><img src="<%#: Item.Cover.Url %>" alt="<%#: Item.Cover.Alt %>" loading="lazy" /></a>
                    <div class="reveal">
                        <p class="eyebrow"><%: T("about.hall.title") %></p>
                        <h2 class="display display--left"><%#: Item.Name %></h2>
                        <span class="rule rule--start"></span>
                        <p class="lead"><%#: Item.Description %></p>
                        <div class="btns">
                            <a class="btn btn--gold" href="Contact.aspx"><%: T("nav.book") %></a>
                            <a class="btn btn--line" href="Halls.aspx"><%: T("hall.view") %></a>
                        </div>
                    </div>
                </div>
            </section>
        </ItemTemplate>
    </asp:Repeater>

</asp:Content>
