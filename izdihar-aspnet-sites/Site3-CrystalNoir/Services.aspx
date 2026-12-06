<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Services.aspx.vb" Inherits="ServicesPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero hero--page">
        <img class="hero__img" src="<%: GalleryAt(4).Url %>" alt="<%: GalleryAt(4).Alt %>" fetchpriority="high" />
        <div class="hero__copy">
            <p class="hero__eyebrow"><%: T("services.eyebrow") %></p>
            <h1 class="hero__title"><%: T("nav.services") %></h1>
        </div>
    </section>

    <section class="sec">
        <div class="wrap wrap--narrow center reveal">
            <p class="intro-text"><%: T("services.title") %></p>
            <span class="rule"></span>
            <p class="intro-small"><%: T("svc.lead") %></p>
        </div>
    </section>

    <%-- SERVICE GROUPS (from App_Data/venue.xml), each beside a photo --%>
    <asp:Repeater runat="server" ItemType="System.String" DataSource='<%# New String() {"celebration", "comfort", "stay"} %>'>
        <ItemTemplate>
            <section class="sec">
                <div class="wrap split <%# If(Container.ItemIndex Mod 2 = 1, "split--rev", "") %>">
                    <div class="split__img reveal"><img src="<%#: GalleryAt(New Integer() {7, 1, 5}(Container.ItemIndex)).Url %>" alt="<%#: GalleryAt(New Integer() {7, 1, 5}(Container.ItemIndex)).Alt %>" loading="lazy" /></div>
                    <div class="split__copy svc__col reveal">
                        <h2 class="display display--left"><%#: T("group." & Item) %></h2>
                        <p class="lead" style="margin:.8rem 0 1.4rem"><%#: T("group." & Item & ".lead") %></p>
                        <ul style="border-top:1px solid var(--gold)">
                            <asp:Repeater runat="server" ItemType="FeatureItem" DataSource="<%# FeaturesIn(Item) %>">
                                <ItemTemplate><li><strong><%#: Item.Text %></strong><span><%#: Item.Detail %></span></li></ItemTemplate>
                            </asp:Repeater>
                        </ul>
                    </div>
                </div>
            </section>
        </ItemTemplate>
    </asp:Repeater>

    <%-- PRICING --%>
    <section class="navy">
        <div class="wrap center reveal">
            <p class="eyebrow"><%: T("pricing.eyebrow") %></p>
            <h2 class="band__title"><%: T("pricing.title") %></h2>
            <div class="price-row">
                <div><span class="num"><%: Num(Venue.StartingPrice) %></span><span class="lbl"><%: T("pricing.from") %> · <%: T("pricing.unit") %></span></div>
                <div><span class="num"><%: Venue.DepositPercent %>%</span><span class="lbl"><%: T("facts.deposit") %></span></div>
                <div><span class="num"><%: Num(Venue.WomenHallCapacity) %></span><span class="lbl"><%: T("pricing.capacity") %></span></div>
            </div>
            <p class="navy__small"><%: T("pricing.note") %></p>
            <div class="btns btns--center"><a class="btn btn--gold" href="Contact.aspx"><%: T("pricing.cta") %></a></div>
        </div>
    </section>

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

</asp:Content>
