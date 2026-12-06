<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Services.aspx.vb" Inherits="ServicesPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <header class="page-top">
        <div class="container">
            <p class="label"><%: T("services.eyebrow") %></p>
            <h1 class="page-top__title"><%: T("services.title") %></h1>
            <p class="muted page-top__lead"><%: T("services.lead") %></p>
        </div>
    </header>

    <%-- PRICING: three glass tiles --%>
    <section class="section section--tight">
        <div class="container">
            <div class="price-row">
                <div class="price-tile price-tile--accent reveal">
                    <span class="label"><%: T("pricing.from") %></span>
                    <span class="price-tile__num"><%: Num(Venue.StartingPrice) %></span>
                    <span class="muted"><%: T("pricing.unit") %></span>
                </div>
                <div class="price-tile reveal">
                    <span class="label"><%: T("pricing.deposit") %></span>
                    <span class="price-tile__num"><%: Venue.DepositPercent %>%</span>
                    <span class="muted"><%: T("facts.deposit") %></span>
                </div>
                <div class="price-tile reveal">
                    <span class="label"><%: T("pricing.capacity") %></span>
                    <span class="price-tile__num"><%: Num(Venue.WomenHallCapacity) %></span>
                    <span class="muted"><%: T("hall.capacity") %></span>
                </div>
            </div>
            <p class="muted price-note reveal"><%: T("pricing.note") %> <a class="link-line" href="Contact.aspx"><%: T("pricing.cta") %> <%= Icon("arrow") %></a></p>
        </div>
    </section>

    <%-- SERVICE GROUPS (from App_Data/venue.xml) --%>
    <asp:Repeater runat="server" ItemType="System.String" DataSource='<%# New String() {"celebration", "comfort", "stay"} %>'>
        <ItemTemplate>
            <section class="section section--tight group-row <%# If(Container.ItemIndex Mod 2 = 0, "section--graphite", "") %>">
                <div class="container group-row__grid">
                    <header class="group-row__head reveal">
                        <span class="group-row__num"><%# (Container.ItemIndex + 1).ToString("00") %></span>
                        <h2 class="h2"><%#: T("group." & Item) %></h2>
                        <p class="muted"><%#: T("group." & Item & ".lead") %></p>
                    </header>
                    <div class="card-grid card-grid--2">
                        <asp:Repeater runat="server" ItemType="FeatureItem" DataSource="<%# FeaturesIn(Item) %>">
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
        </ItemTemplate>
    </asp:Repeater>

    <section class="cta">
        <div class="cta__bg" style="background-image:url('<%: GalleryAt(6).Url %>')" aria-hidden="true"></div>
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
