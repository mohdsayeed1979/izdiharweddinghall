<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Halls.aspx.vb" Inherits="HallsPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <header class="page-top">
        <div class="container">
            <p class="label"><%: T("halls.eyebrow") %></p>
            <h1 class="page-top__title"><%: T("halls.title") %></h1>
            <p class="muted page-top__lead"><%: T("halls.lead") %></p>
        </div>
    </header>

    <%-- One panel per hall in App_Data/halls.xml; photos from Content/halls/<id>/ --%>
    <asp:Repeater runat="server" ItemType="HallItem" DataSource="<%# Halls() %>">
        <ItemTemplate>
            <section class="hall-panel" id="<%#: Item.Id %>" data-hall>
                <figure class="hall-panel__stage">
                    <img src="<%#: Item.Cover.Url %>" alt="<%#: Item.Cover.Alt %>" data-hall-main />
                    <span class="hall-panel__index"><%# (Container.ItemIndex + 1).ToString("00") %></span>
                </figure>
                <div class="container hall-panel__body">
                    <div class="hall-panel__info glass reveal">
                        <p class="label"><%#: Item.Section %></p>
                        <h2 class="h2"><%#: Item.Name %></h2>
                        <p class="hall-panel__tagline"><%#: Item.Tagline %></p>
                        <p class="muted"><%#: Item.Description %></p>
                        <div class="metrics">
                            <div><span><%#: Num(Item.Capacity) %></span><small><%: T("hall.capacity") %></small></div>
                            <div><span><%: Num(Venue.StartingPrice) %></span><small><%: T("facts.price.short") %></small></div>
                            <div><span><%: Venue.DepositPercent %>%</span><small><%: T("pricing.deposit") %></small></div>
                        </div>
                        <ul class="tick-list">
                            <asp:Repeater runat="server" ItemType="System.String" DataSource="<%# Item.Highlights %>">
                                <ItemTemplate><li><%#: Item %></li></ItemTemplate>
                            </asp:Repeater>
                        </ul>
                        <div class="btn-row">
                            <a class="btn btn--ice" href="Contact.aspx?hall=<%#: Item.Id %>"><%: T("hall.cta") %></a>
                            <a class="btn btn--glass" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("contact.whatsapp") %></a>
                        </div>
                    </div>
                    <div class="hall-panel__thumbs reveal" role="group" aria-label="<%: T("hall.photos") %>">
                        <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Item.Images %>">
                            <ItemTemplate>
                                <button type="button" class="thumb" data-hall-thumb data-src="<%#: Item.Url %>" data-alt="<%#: Item.Alt %>" aria-pressed="<%# If(Container.ItemIndex = 0, "true", "false") %>">
                                    <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                                </button>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </section>
        </ItemTemplate>
    </asp:Repeater>

    <section class="section">
        <div class="container">
            <header class="head-row reveal">
                <div>
                    <p class="label"><%: T("group.celebration") %></p>
                    <h2 class="h2"><%: T("features.title") %></h2>
                </div>
            </header>
            <div class="card-grid">
                <asp:Repeater runat="server" ItemType="FeatureItem" DataSource='<%# FeaturesIn("celebration") %>'>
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

</asp:Content>
