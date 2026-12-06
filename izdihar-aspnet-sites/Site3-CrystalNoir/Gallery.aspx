<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Gallery.aspx.vb" Inherits="GalleryPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <header class="page-top">
        <div class="container page-top__split">
            <div>
                <p class="label"><%: T("gallery.eyebrow") %></p>
                <h1 class="page-top__title"><%: T("gallery.title") %></h1>
                <p class="muted page-top__lead"><%: T("gallery.lead") %></p>
            </div>
            <%-- Filter buttons appear automatically for categories set in App_Data/gallery.xml --%>
            <div class="pills" role="group" aria-label="<%: T("gallery.title") %>">
                <button type="button" class="pill" data-filter="all" aria-pressed="true"><%: T("gallery.all") %> <sup><%: Gallery().Count %></sup></button>
                <asp:Repeater runat="server" ItemType="CategoryItem" DataSource="<%# GalleryCategories() %>">
                    <ItemTemplate>
                        <button type="button" class="pill" data-filter="<%#: Item.Key %>" aria-pressed="false"><%#: Item.Label %> <sup><%#: Item.Count %></sup></button>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </header>

    <section class="section section--tight">
        <div class="container">
            <%-- Every image in Content/gallery is listed here automatically --%>
            <div class="grid4">
                <asp:Repeater runat="server" ItemType="ImageItem" DataSource="<%# Gallery() %>">
                    <ItemTemplate>
                        <a class="grid4__item sheen reveal" href="<%#: Item.Url %>" data-category="<%#: Item.Category %>" data-lightbox="gallery" data-alt="<%#: Item.Alt %>" data-caption="<%#: Item.Caption %>">
                            <img src="<%#: Item.Url %>" alt="<%#: Item.Alt %>" loading="lazy" />
                            <span class="grid4__cap"><span><%# (Container.ItemIndex + 1).ToString("00") %></span><%#: Item.Caption %></span>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <section class="cta cta--slim">
        <div class="container cta__inner reveal">
            <h2 class="cta__title"><%: T("cta.title") %></h2>
            <div class="btn-row btn-row--center">
                <a class="btn btn--ice" href="Contact.aspx"><%: T("nav.book") %></a>
                <a class="btn btn--glass" href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener"><%= Icon("whatsapp") %> <%: T("cta.whatsapp") %></a>
            </div>
        </div>
    </section>

</asp:Content>
