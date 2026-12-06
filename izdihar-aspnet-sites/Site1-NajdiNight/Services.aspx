<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Services.aspx.vb" Inherits="ServicesPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="page-hero__bg" style="background-image:url('<%: GalleryAt(6).Url %>')" aria-hidden="true"></div>
        <div class="container page-hero__inner">
            <p class="eyebrow eyebrow--light"><%: T("services.eyebrow") %></p>
            <h1 class="page-hero__title"><%: T("services.title") %></h1>
            <p class="page-hero__lead"><%: T("services.lead") %></p>
        </div>
        <div class="frieze frieze--emerald" aria-hidden="true"></div>
    </section>

    <%-- PRICING --%>
    <section class="section pricing">
        <div class="container">
            <header class="section-head section-head--center reveal">
                <p class="eyebrow"><%: T("pricing.eyebrow") %></p>
                <h2 class="section-title"><%: T("pricing.title") %></h2>
            </header>
            <div class="pricing__grid">
                <div class="price-card price-card--main reveal">
                    <span class="price-card__label"><%: T("pricing.from") %></span>
                    <span class="price-card__num"><%: Num(Venue.StartingPrice) %></span>
                    <span class="price-card__unit"><%: T("pricing.unit") %></span>
                </div>
                <div class="price-card reveal">
                    <span class="price-card__label"><%: T("pricing.deposit") %></span>
                    <span class="price-card__num"><%: Venue.DepositPercent %>%</span>
                    <span class="price-card__unit"><%: T("facts.deposit") %></span>
                </div>
                <div class="price-card reveal">
                    <span class="price-card__label"><%: T("pricing.capacity") %></span>
                    <span class="price-card__num"><%: Num(Venue.WomenHallCapacity) %></span>
                    <span class="price-card__unit"><%: T("hall.capacity") %></span>
                </div>
            </div>
            <p class="pricing__note reveal"><%: T("pricing.note") %></p>
            <p class="center"><a class="btn btn--emerald" href="Contact.aspx"><%: T("pricing.cta") %></a></p>
        </div>
    </section>

    <%-- SERVICE GROUPS (from App_Data/venue.xml) --%>
    <section class="section section--deep service-groups">
        <div class="pattern-najdi" aria-hidden="true"></div>
        <div class="container">
            <asp:Repeater runat="server" ItemType="System.String" DataSource='<%# New String() {"celebration", "comfort", "stay"} %>'>
                <ItemTemplate>
                    <div class="service-group reveal">
                        <div class="service-group__head">
                            <span class="service-group__num" aria-hidden="true">0<%# Container.ItemIndex + 1 %></span>
                            <h2 class="service-group__title"><%#: T("group." & Item) %></h2>
                            <p class="service-group__lead"><%#: T("group." & Item & ".lead") %></p>
                        </div>
                        <div class="service-group__items">
                            <asp:Repeater runat="server" ItemType="FeatureItem" DataSource="<%# FeaturesIn(Item) %>">
                                <ItemTemplate>
                                    <div class="service">
                                        <span class="feature__icon"><%# Icon(Item.Key) %></span>
                                        <div>
                                            <h3 class="service__title"><%#: Item.Text %></h3>
                                            <p class="service__text"><%#: Item.Detail %></p>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <section class="cta-band">
        <div class="cta-band__bg" style="background-image:url('<%: GalleryAt(0).Url %>')" aria-hidden="true"></div>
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
