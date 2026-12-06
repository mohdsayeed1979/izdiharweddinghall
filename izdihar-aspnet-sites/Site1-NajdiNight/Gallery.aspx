<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Gallery.aspx.vb" Inherits="GalleryPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-hero">
        <div class="page-hero__bg" style="background-image:url('<%: GalleryAt(2).Url %>')" aria-hidden="true"></div>
        <div class="container page-hero__inner">
            <p class="eyebrow eyebrow--light"><%: T("gallery.eyebrow") %></p>
            <h1 class="page-hero__title"><%: T("gallery.title") %></h1>
            <p class="page-hero__lead"><%: T("gallery.lead") %></p>
        </div>
        <div class="frieze frieze--emerald" aria-hidden="true"></div>
    </section>

    <section class="section gallery-page">
        <div class="container">
            <%-- Filter buttons appear automatically for categories set in App_Data/gallery.xml --%>
            <div class="filters" role="group" aria-label="<%: T("gallery.title") %>">
                <button type="button" class="chip" data-filter="all" aria-pressed="true"><%: T("gallery.all") %> <span><%: Gallery().Count %></span></button>
                <asp:Repeater runat="server" ItemType="CategoryItem" DataSource="<%# GalleryCategories() %>">
                    <ItemTemplate>
                        <button type="button" class="chip" data-filter="<%#: Item.Key %>" aria-pressed="false"><%#: Item.Label %> <span><%#: Item.Count %></span></button>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <%-- Every image in Content/gallery is listed here automatically --%>
            <div class="masonry">
                <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Gallery() %>">
                    <ItemTemplate>
                        <figure class="masonry__item reveal" data-category="<%#: Item.Category %>">
                            <a href="<%#: Item.Url %>" data-lightbox="gallery" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                                <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                            </a>
                            <figcaption><%#: Item.Caption %></figcaption>
                        </figure>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <section class="cta-band cta-band--compact">
        <div class="container cta-band__inner reveal">
            <h2 class="section-title"><%: T("cta.title") %></h2>
            <div class="btn-row btn-row--center">
                <a class="btn btn--tan" href="Contact.aspx"><%: T("nav.book") %></a>
                <a class="btn btn--ghost" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("cta.whatsapp") %></a>
            </div>
        </div>
    </section>

</asp:Content>
