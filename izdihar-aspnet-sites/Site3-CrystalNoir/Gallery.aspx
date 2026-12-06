<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Gallery.aspx.vb" Inherits="GalleryPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero hero--page">
        <img class="hero__img" src="<%: GalleryAt(2).Url %>" alt="<%: GalleryAt(2).Alt %>" fetchpriority="high" />
        <div class="hero__copy">
            <p class="hero__eyebrow"><%: T("gallery.eyebrow") %></p>
            <h1 class="hero__title"><%: T("nav.gallery") %></h1>
        </div>
    </section>

    <section class="sec">
        <div class="wrap">
            <header class="wrap--narrow center reveal" style="margin-inline:auto">
                <p class="intro-text"><%: T("gallery.lead") %></p>
                <span class="rule"></span>
            </header>

            <%-- Filter buttons appear automatically for categories set in App_Data/gallery.xml --%>
            <div class="filters" role="group" aria-label="<%: T("gallery.title") %>">
                <button type="button" data-filter="all" aria-pressed="true"><%: T("gallery.all") %> <sup><%: Gallery().Count %></sup></button>
                <asp:Repeater runat="server" ItemType="CategoryItem" DataSource="<%# GalleryCategories() %>">
                    <ItemTemplate>
                        <button type="button" data-filter="<%#: Item.Key %>" aria-pressed="false"><%#: Item.Label %> <sup><%#: Item.Count %></sup></button>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <%-- Every image in Content/gallery is listed here automatically --%>
            <div class="masonry">
                <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Gallery() %>">
                    <ItemTemplate>
                        <a href="<%#: Item.Url %>" data-category="<%#: Item.Category %>" data-lightbox="gallery" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                            <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                            <span class="cap"><%#: Item.Caption %></span>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <section class="band band--cta">
        <img class="band__img" src="<%: GalleryAt(7).Url %>" alt="" loading="lazy" />
        <div class="wrap band__copy reveal">
            <h2 class="band__title"><%: T("cta.title") %></h2>
            <div class="btns btns--center">
                <a class="btn btn--gold" href="Contact.aspx"><%: T("cta.enquire") %></a>
                <a class="btn btn--navy" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%: T("contact.whatsapp") %></a>
            </div>
        </div>
    </section>

</asp:Content>
