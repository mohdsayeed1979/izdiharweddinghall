<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Dining.aspx.vb" Inherits="DiningPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero hero--page">
        <img class="hero__img" src="<%: Img("~/Content/stock/dining-hero.jpg") %>" alt="" fetchpriority="high" />
        <div class="hero__copy">
            <p class="hero__eyebrow"><%: T("dining.eyebrow") %></p>
            <h1 class="hero__title"><%: T("nav.dining") %></h1>
        </div>
    </section>

    <section class="sec">
        <div class="wrap wrap--narrow center reveal">
            <h2 class="display"><%: T("dining.title") %></h2>
            <span class="rule"></span>
            <p class="center-lead" style="max-width:720px"><%: T("dining.body") %></p>
            <p class="quote"><%: T("dining.quote") %></p>
        </div>
    </section>

    <%-- Six photo tiles; pictures live in Content/stock/ (replace with your own any time) --%>
    <section class="sec">
        <div class="wrap">
            <div class="tiles">
                <asp:Repeater runat="server" ItemType="System.String" DataSource='<%# New String() {"d1|coffee", "d2|dinner", "d3|sweets", "d4|catering", "d5|halal", "d6|restaurant"} %>'>
                    <ItemTemplate>
                        <article class="tile reveal">
                            <img src="<%# Img("~/Content/stock/" & Item.Split("|"c)(1) & ".jpg") %>" alt="<%#: T(Item.Split("|"c)(0) & ".t") %>" loading="lazy" />
                            <div class="tile__copy">
                                <h3 class="tile__title"><%#: T(Item.Split("|"c)(0) & ".t") %></h3>
                                <p class="tile__text"><%#: T(Item.Split("|"c)(0) & ".d") %></p>
                            </div>
                        </article>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <p class="source-note center"><%: T("dining.photos") %></p>
        </div>
    </section>

    <section class="band band--cta">
        <img class="band__img" src="<%: Img("~/Content/stock/dining-band.jpg") %>" alt="" loading="lazy" />
        <div class="wrap band__copy reveal">
            <h2 class="band__title"><%: T("dining.cta") %></h2>
            <div class="btns btns--center">
                <a class="btn btn--gold" href="Contact.aspx"><%: T("cta.enquire") %></a>
                <a class="btn btn--navy" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%: T("contact.whatsapp") %></a>
            </div>
        </div>
    </section>

    <section class="sec">
        <div class="wrap wrap--narrow">
            <header class="center reveal">
                <h2 class="display"><%: T("faq.title") %></h2>
                <span class="rule"></span>
            </header>
            <div class="faq">
                <asp:Repeater runat="server" ItemType="System.Int32" DataSource='<%# New Integer() {4, 2, 7} %>'>
                    <ItemTemplate>
                        <details <%# If(Container.ItemIndex = 0, "open", "") %>>
                            <summary><%#: T("faq." & Item & ".q") %></summary>
                            <p><%#: T("faq." & Item & ".a") %></p>
                        </details>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

</asp:Content>
