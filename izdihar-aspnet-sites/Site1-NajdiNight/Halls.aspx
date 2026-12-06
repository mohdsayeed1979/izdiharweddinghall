<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Halls.aspx.vb" Inherits="HallsPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="page-hero__bg" style="background-image:url('<%: GalleryAt(1).Url %>')" aria-hidden="true"></div>
        <div class="container page-hero__inner">
            <p class="eyebrow eyebrow--light"><%: T("halls.eyebrow") %></p>
            <h1 class="page-hero__title"><%: T("halls.title") %></h1>
            <p class="page-hero__lead"><%: T("halls.lead") %></p>
        </div>
        <div class="frieze frieze--emerald" aria-hidden="true"></div>
    </section>

    <%-- One block per hall in App_Data/halls.xml; photos come from Content/halls/<id>/ --%>
    <asp:Repeater runat="server" ItemType="HallItem" DataSource="<%# Halls() %>">
        <ItemTemplate>
            <section class="section hall-block <%# If(Container.ItemIndex Mod 2 = 1, "hall-block--flip section--sand", "") %>" id="<%#: Item.Id %>" data-hall>
                <div class="container hall-block__grid">
                    <div class="hall-block__media reveal">
                        <div class="arch arch--wide hall-block__main">
                            <img src="<%#: Item.Cover.Url %>" alt="<%#: Item.Cover.Alt %>" data-hall-main />
                        </div>
                        <div class="hall-block__thumbs" role="group" aria-label="<%: T("hall.photos") %>">
                            <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Item.Images %>">
                                <ItemTemplate>
                                    <button type="button" class="thumb" data-hall-thumb data-src="<%#: Item.Url %>" data-alt="<%#: Item.Alt %>" aria-pressed="<%# If(Container.ItemIndex = 0, "true", "false") %>">
                                        <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                                    </button>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                    <div class="hall-block__copy reveal">
                        <p class="eyebrow"><%#: Item.Section %></p>
                        <h2 class="section-title"><%#: Item.Name %></h2>
                        <p class="hall-feature__tagline"><%#: Item.Tagline %></p>
                        <p><%#: Item.Description %></p>
                        <dl class="stat-row">
                            <div><dt><%: T("hall.capacity.label") %></dt><dd><%#: Num(Item.Capacity) %> <small><%: T("hall.capacity") %></small></dd></div>
                            <div><dt><%: T("hall.from") %></dt><dd><%: Num(Venue.StartingPrice) %> <small><%: T("facts.price.short") %></small></dd></div>
                            <div><dt><%: T("pricing.deposit") %></dt><dd><%: Venue.DepositPercent %>%</dd></div>
                        </dl>
                        <ul class="diamond-list">
                            <asp:Repeater runat="server" ItemType="System.String" DataSource="<%# Item.Highlights %>">
                                <ItemTemplate><li><%#: Item %></li></ItemTemplate>
                            </asp:Repeater>
                        </ul>
                        <div class="btn-row">
                            <a class="btn btn--emerald" href="Contact.aspx?hall=<%#: Item.Id %>"><%: T("hall.cta") %></a>
                            <a class="btn btn--line" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("contact.whatsapp") %></a>
                        </div>
                    </div>
                </div>
            </section>
        </ItemTemplate>
    </asp:Repeater>

    <section class="section section--deep features">
        <div class="pattern-najdi" aria-hidden="true"></div>
        <div class="container">
            <header class="section-head section-head--center reveal">
                <p class="eyebrow eyebrow--light"><%: T("group.celebration") %></p>
                <h2 class="section-title"><%: T("features.title") %></h2>
            </header>
            <div class="feature-grid feature-grid--4">
                <asp:Repeater runat="server" ItemType="FeatureItem" DataSource='<%# FeaturesIn("celebration") %>'>
                    <ItemTemplate>
                        <div class="feature reveal">
                            <span class="feature__icon"><%# Icon(Item.Key) %></span>
                            <h3 class="feature__title"><%#: Item.Text %></h3>
                            <p class="feature__text"><%#: Item.Detail %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

</asp:Content>
