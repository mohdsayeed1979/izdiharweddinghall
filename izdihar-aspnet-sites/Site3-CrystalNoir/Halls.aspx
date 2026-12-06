<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Halls.aspx.vb" Inherits="HallsPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero hero--page">
        <img class="hero__img" src="<%: GalleryAt(0).Url %>" alt="<%: GalleryAt(0).Alt %>" fetchpriority="high" />
        <div class="hero__copy">
            <p class="hero__eyebrow"><%: T("halls.eyebrow") %></p>
            <h1 class="hero__title"><%: T("nav.halls") %></h1>
        </div>
    </section>

    <section class="sec">
        <div class="wrap wrap--narrow center reveal">
            <p class="intro-text"><%: T("halls.title") %></p>
            <span class="rule"></span>
            <p class="intro-small"><%: T("halls.lead") %></p>
        </div>
    </section>

    <%-- One block per hall in App_Data/halls.xml; photos from Content/halls/<id>/ --%>
    <asp:Repeater runat="server" ItemType="HallItem" DataSource="<%# Halls() %>">
        <ItemTemplate>
            <section class="sec hall-block" id="<%#: Item.Id %>" data-hall>
                <div class="wrap">
                    <figure class="hall-main reveal"><img src="<%#: Item.Cover.Url %>" alt="<%#: Item.Cover.Alt %>" data-hall-main /></figure>
                    <div class="thumbs" role="group" aria-label="<%: T("hall.photos") %>">
                        <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Item.Images %>">
                            <ItemTemplate>
                                <button type="button" class="thumb" data-hall-thumb data-src="<%#: Item.Url %>" data-alt="<%#: Item.Alt %>" aria-pressed="<%# If(Container.ItemIndex = 0, "true", "false") %>">
                                    <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                                </button>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>

                    <div class="hall-info">
                        <div class="reveal">
                            <p class="eyebrow"><%#: Item.Section %></p>
                            <h2 class="display display--left"><%#: Item.Name %></h2>
                            <p class="hall-tagline"><%#: Item.Tagline %></p>
                            <span class="rule rule--start"></span>
                            <p class="lead"><%#: Item.Description %></p>
                        </div>
                        <div class="reveal">
                            <dl class="facts">
                                <div><dt><%: T("hall.capacity.label") %></dt><dd><%#: Num(Item.Capacity) %> <small><%: T("hall.capacity") %></small></dd></div>
                                <div><dt><%: T("facts.from") %></dt><dd><%: Num(Venue.StartingPrice) %> <small><%: T("facts.price.short") %></small></dd></div>
                                <div><dt><%: T("pricing.deposit") %></dt><dd><%: Venue.DepositPercent %>%</dd></div>
                            </dl>
                            <ul class="tick">
                                <asp:Repeater runat="server" ItemType="System.String" DataSource="<%# Item.Highlights %>">
                                    <ItemTemplate><li><%#: Item %></li></ItemTemplate>
                                </asp:Repeater>
                            </ul>
                            <div class="btns">
                                <a class="btn btn--gold" href="Contact.aspx?hall=<%#: Item.Id %>"><%: T("hall.cta") %></a>
                                <a class="btn btn--line" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("contact.whatsapp") %></a>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </ItemTemplate>
    </asp:Repeater>

    <section class="band">
        <img class="band__img" src="<%: GalleryAt(6).Url %>" alt="" loading="lazy" />
        <div class="wrap wrap--narrow band__copy reveal">
            <p class="eyebrow eyebrow--light"><%: T("promise.eyebrow") %></p>
            <p class="band__text"><%: T("promise.text") %></p>
        </div>
    </section>

    <section class="sec sec--tint">
        <div class="wrap">
            <header class="center reveal">
                <h2 class="display"><%: T("svc.title") %></h2>
                <span class="rule"></span>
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

</asp:Content>
