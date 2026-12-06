<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Contact.aspx.vb" Inherits="ContactPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero hero--page">
        <img class="hero__img" src="<%: GalleryAt(3).Url %>" alt="<%: GalleryAt(3).Alt %>" fetchpriority="high" />
        <div class="hero__copy">
            <p class="hero__eyebrow"><%: T("contact.eyebrow") %></p>
            <h1 class="hero__title"><%: T("nav.contact") %></h1>
        </div>
    </section>

    <section class="sec">
        <div class="wrap contact-grid">

            <div class="reveal">
                <h2 class="display display--left"><%: T("contact.title") %></h2>
                <span class="rule rule--start"></span>
                <p class="lead" style="margin-bottom:2rem"><%: T("contact.lead") %></p>
                <ul class="contact-list">
                    <li><small><%: T("contact.whatsapp") %></small><a href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener" dir="ltr"><%: Venue.PhoneDisplay %></a></li>
                    <li><small><%: T("contact.phone") %></small><a href="<%: TelUrl() %>" dir="ltr"><%: Venue.PhoneDisplay %></a></li>
                    <li><small><%: T("contact.email") %></small><a href="<%: MailUrl() %>"><%: Venue.Email %></a></li>
                    <li><small><%: T("contact.location") %></small><a href="<%: Venue.MapUrl %>" target="_blank" rel="noopener"><%: Venue.City %></a></li>
                </ul>
                <a class="more" style="margin-top:1.4rem" href="<%: Venue.MapUrl %>" target="_blank" rel="noopener"><%: T("contact.map") %></a>
            </div>

            <div class="form-card reveal">
                <asp:Panel ID="pnlForm" runat="server" DefaultButton="btnSend">
                    <h2 class="form-title"><%: T("contact.formtitle") %></h2>
                    <asp:Literal ID="ltlErrors" runat="server" />
                    <div class="form-grid">
                        <div class="field">
                            <label for="txtName"><%: T("form.name") %> *</label>
                            <asp:TextBox ID="txtName" runat="server" MaxLength="80" autocomplete="name" required="required" />
                        </div>
                        <div class="field">
                            <label for="txtPhone"><%: T("form.phone") %> *</label>
                            <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" MaxLength="20" autocomplete="tel" dir="ltr" required="required" />
                        </div>
                        <div class="field field--full">
                            <label for="txtEmail"><%: T("form.email") %> (<%: T("form.optional") %>)</label>
                            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" MaxLength="120" autocomplete="email" dir="ltr" />
                        </div>
                        <div class="field">
                            <label for="ddlType"><%: T("form.type") %></label>
                            <asp:DropDownList ID="ddlType" runat="server" />
                        </div>
                        <div class="field">
                            <label for="ddlHall"><%: T("form.hall") %></label>
                            <asp:DropDownList ID="ddlHall" runat="server" />
                        </div>
                        <div class="field">
                            <label for="txtDate"><%: T("form.date") %></label>
                            <asp:TextBox ID="txtDate" runat="server" TextMode="Date" />
                        </div>
                        <div class="field">
                            <label for="txtGuests"><%: T("form.guests") %></label>
                            <asp:TextBox ID="txtGuests" runat="server" TextMode="Number" min="1" max="5000" />
                        </div>
                        <div class="field field--full">
                            <label for="txtMessage"><%: T("form.message") %></label>
                            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="4" MaxLength="2000" />
                        </div>
                        <div class="hp" aria-hidden="true">
                            <label for="txtWebsite">Website</label>
                            <asp:TextBox ID="txtWebsite" runat="server" tabindex="-1" autocomplete="off" />
                        </div>
                    </div>
                    <asp:Button ID="btnSend" runat="server" CssClass="btn btn--gold btn--block" Text="" />
                    <p class="form-note"><%: T("form.privacy") %></p>
                </asp:Panel>

                <asp:Panel ID="pnlThanks" runat="server" Visible="false" CssClass="thanks">
                    <h2 class="form-title"><%: T("form.thanks.title") %></h2>
                    <span class="rule"></span>
                    <p class="lead"><%: T("form.thanks.body") %></p>
                    <p class="thanks__ref"><%: T("form.thanks.ref") %>: <strong dir="ltr"><asp:Literal ID="ltlReference" runat="server" /></strong></p>
                    <asp:HyperLink ID="lnkWhatsApp" runat="server" CssClass="btn btn--gold" Target="_blank"><%= Icon("whatsapp") %> <%: T("form.thanks.whatsapp") %></asp:HyperLink>
                </asp:Panel>
            </div>
        </div>
    </section>

    <section class="sec sec--tint">
        <div class="wrap wrap--narrow">
            <header class="center reveal">
                <h2 class="display"><%: T("journey.title") %></h2>
                <span class="rule"></span>
            </header>
            <div class="faq">
                <asp:Repeater runat="server" ItemType="System.Int32" DataSource='<%# New Integer() {8, 3, 2, 1} %>'>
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
