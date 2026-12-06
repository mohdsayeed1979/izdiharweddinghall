<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Halls.aspx.vb" Inherits="HallsPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <header class="page-head">
        <div class="container page-head__inner">
            <p class="kicker kicker--center"><%: T("halls.eyebrow") %></p>
            <h1 class="page-head__title"><%: T("halls.title") %></h1>
            <p class="page-head__lead"><%: T("halls.lead") %></p>
        </div>
    </header>

    <%-- One spread per hall in App_Data/halls.xml; photos from Content/halls/<id>/ --%>
    <asp:Repeater runat="server" ItemType="HallItem" DataSource="<%# Halls() %>">
        <ItemTemplate>
            <article class="section spread <%# If(Container.ItemIndex Mod 2 = 1, "spread--flip", "") %>" id="<%#: Item.Id %>" data-hall>
                <div class="container spread__grid">
                    <div class="spread__photos reveal">
                        <figure class="spread__main"><img src="<%#: Item.Cover.Url %>" alt="<%#: Item.Cover.Alt %>" data-hall-main /></figure>
                        <div class="spread__thumbs" role="group" aria-label="<%: T("hall.photos") %>">
                            <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Item.Images %>">
                                <ItemTemplate>
                                    <button type="button" class="thumb" data-hall-thumb data-src="<%#: Item.Url %>" data-alt="<%#: Item.Alt %>" aria-pressed="<%# If(Container.ItemIndex = 0, "true", "false") %>">
                                        <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                                    </button>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                    <div class="spread__copy reveal">
                        <span class="spread__no">N° <%# (Container.ItemIndex + 1).ToString("00") %></span>
                        <p class="kicker"><span class="kicker__line"></span><%#: Item.Section %></p>
                        <h2 class="title"><%#: Item.Name %></h2>
                        <p class="hall-card__tagline"><%#: Item.Tagline %></p>
                        <p><%#: Item.Description %></p>
                        <dl class="spec">
                            <div><dt><%: T("hall.capacity.label") %></dt><dd><%#: Num(Item.Capacity) %> <%: T("hall.capacity") %></dd></div>
                            <div><dt><%: T("hall.from") %></dt><dd><%: T("facts.from") %> <%: Num(Venue.StartingPrice) %> <%: T("facts.price.short") %></dd></div>
                            <div><dt><%: T("pricing.deposit") %></dt><dd><%: Venue.DepositPercent %>%</dd></div>
                        </dl>
                        <ul class="petal-list">
                            <asp:Repeater runat="server" ItemType="System.String" DataSource="<%# Item.Highlights %>">
                                <ItemTemplate><li><%#: Item %></li></ItemTemplate>
                            </asp:Repeater>
                        </ul>
                        <div class="btn-row">
                            <a class="btn btn--plum" href="Contact.aspx?hall=<%#: Item.Id %>"><%: T("hall.cta") %></a>
                            <a class="link-underline" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%: T("cta.whatsapp") %> <%= Icon("arrow") %></a>
                        </div>
                    </div>
                </div>
            </article>
        </ItemTemplate>
    </asp:Repeater>

    <section class="section section--blush services-index">
        <div class="container">
            <header class="section-head reveal">
                <p class="kicker"><span class="kicker__line"></span><%: T("group.celebration") %></p>
                <h2 class="title"><%: T("features.title") %></h2>
            </header>
            <ol class="index-list">
                <asp:Repeater runat="server" ItemType="FeatureItem" DataSource='<%# FeaturesIn("celebration") %>'>
                    <ItemTemplate>
                        <li class="index-list__item reveal">
                            <span class="index-list__num"><%# (Container.ItemIndex + 1).ToString("00") %></span>
                            <span class="index-list__icon"><%# Icon(Item.Key) %></span>
                            <span class="index-list__text"><strong><%#: Item.Text %></strong><small><%#: Item.Detail %></small></span>
                        </li>
                    </ItemTemplate>
                </asp:Repeater>
            </ol>
        </div>
    </section>

</asp:Content>
