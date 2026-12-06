<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Services.aspx.vb" Inherits="ServicesPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <header class="page-head">
        <div class="container page-head__inner">
            <p class="kicker kicker--center"><%: T("services.eyebrow") %></p>
            <h1 class="page-head__title"><%: T("services.title") %></h1>
            <p class="page-head__lead"><%: T("services.lead") %></p>
        </div>
    </header>

    <%-- PRICING: an invitation-style card --%>
    <section class="section pricing">
        <div class="container pricing__grid">
            <figure class="pricing__img reveal"><img src="<%: GalleryAt(7).Url %>" alt="<%: GalleryAt(7).Alt %>" loading="lazy" /></figure>
            <div class="invite reveal">
                <p class="kicker kicker--center"><%: T("pricing.eyebrow") %></p>
                <h2 class="title"><%: T("pricing.title") %></h2>
                <div class="invite__price">
                    <span class="invite__from"><%: T("pricing.from") %></span>
                    <span class="invite__num"><%: Num(Venue.StartingPrice) %></span>
                    <span class="invite__unit"><%: T("pricing.unit") %></span>
                </div>
                <dl class="invite__rows">
                    <div><dt><%: T("pricing.deposit") %></dt><dd><%: Venue.DepositPercent %>%</dd></div>
                    <div><dt><%: T("pricing.capacity") %></dt><dd><%: Num(Venue.WomenHallCapacity) %> <%: T("hall.capacity") %></dd></div>
                    <div><dt><%: T("facts.halal") %></dt><dd>✓</dd></div>
                </dl>
                <p class="invite__note"><%: T("pricing.note") %></p>
                <a class="btn btn--plum" href="Contact.aspx"><%: T("pricing.cta") %></a>
            </div>
        </div>
    </section>

    <%-- SERVICE GROUPS (from App_Data/venue.xml) --%>
    <section class="section section--blush">
        <div class="container">
            <div class="columns3">
                <asp:Repeater runat="server" ItemType="System.String" DataSource='<%# New String() {"celebration", "comfort", "stay"} %>'>
                    <ItemTemplate>
                        <div class="col-card reveal">
                            <span class="col-card__num"><%# (Container.ItemIndex + 1).ToString("00") %></span>
                            <h2 class="col-card__title"><%#: T("group." & Item) %></h2>
                            <p class="col-card__lead"><%#: T("group." & Item & ".lead") %></p>
                            <ul class="col-card__list">
                                <asp:Repeater runat="server" ItemType="FeatureItem" DataSource="<%# FeaturesIn(Item) %>">
                                    <ItemTemplate>
                                        <li>
                                            <span class="index-list__icon"><%# Icon(Item.Key) %></span>
                                            <span><strong><%#: Item.Text %></strong><small><%#: Item.Detail %></small></span>
                                        </li>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </ul>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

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
            <figure class="cta__img reveal"><img src="<%: GalleryAt(4).Url %>" alt="<%: GalleryAt(4).Alt %>" loading="lazy" /></figure>
        </div>
    </section>

</asp:Content>
