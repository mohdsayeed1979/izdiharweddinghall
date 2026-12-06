<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Gallery.aspx.vb" Inherits="GalleryPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <header class="page-head">
        <div class="container page-head__inner">
            <p class="kicker kicker--center"><%: T("gallery.eyebrow") %></p>
            <h1 class="page-head__title"><%: T("gallery.title") %></h1>
            <p class="page-head__lead"><%: T("gallery.lead") %></p>
            <%-- Filter buttons appear automatically for categories set in App_Data/gallery.xml --%>
            <div class="tabs" role="group" aria-label="<%: T("gallery.title") %>">
                <button type="button" class="tab" data-filter="all" aria-pressed="true"><%: T("gallery.all") %></button>
                <asp:Repeater runat="server" ItemType="CategoryItem" DataSource="<%# GalleryCategories() %>">
                    <ItemTemplate>
                        <button type="button" class="tab" data-filter="<%#: Item.Key %>" aria-pressed="false"><%#: Item.Label %></button>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </header>

    <section class="section gallery-page">
        <div class="container">
            <%-- Every image in Content/gallery is listed here automatically --%>
            <div class="mosaic">
                <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Gallery() %>">
                    <ItemTemplate>
                        <figure class="mosaic__item reveal" data-category="<%#: Item.Category %>">
                            <a href="<%#: Item.Url %>" data-lightbox="gallery" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                                <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                            </a>
                            <figcaption><span><%# (Container.ItemIndex + 1).ToString("00") %></span> <%#: Item.Caption %></figcaption>
                        </figure>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <section class="cta cta--slim">
        <div class="container center-text reveal">
            <h2 class="title"><%: T("cta.title") %></h2>
            <div class="btn-row btn-row--center">
                <a class="btn btn--rose" href="Contact.aspx"><%: T("nav.book") %></a>
                <a class="btn btn--outline-light" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("cta.whatsapp") %></a>
            </div>
        </div>
    </section>

</asp:Content>
