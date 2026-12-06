<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Contact.aspx.vb" Inherits="ContactPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <header class="page-head">
        <div class="container page-head__inner">
            <p class="kicker kicker--center"><%: T("contact.eyebrow") %></p>
            <h1 class="page-head__title"><%: T("contact.title") %></h1>
            <p class="page-head__lead"><%: T("contact.lead") %></p>
        </div>
    </header>

    <section class="section contact">
        <div class="container contact__grid">

            <aside class="contact__side reveal">
                <figure class="contact__img"><img src="<%: GalleryAt(5).Url %>" alt="<%: GalleryAt(5).Alt %>" loading="lazy" /></figure>
                <dl class="contact__rows">
                    <div><dt><%: T("contact.whatsapp") %></dt><dd><a href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener" dir="ltr"><%: Venue.PhoneDisplay %></a></dd></div>
                    <div><dt><%: T("contact.phone") %></dt><dd><a href="<%: TelUrl() %>" dir="ltr"><%: Venue.PhoneDisplay %></a></dd></div>
                    <div><dt><%: T("contact.email") %></dt><dd><a href="<%: MailUrl() %>"><%: Venue.Email %></a></dd></div>
                    <div><dt><%: T("contact.location") %></dt><dd><%: Venue.City %><br /><a class="link-underline" href="<%: Venue.MapUrl %>" target="_blank" rel="noopener"><%: T("contact.map") %> <%= Icon("arrow") %></a></dd></div>
                </dl>
            </aside>

            <div class="letter reveal">
                <asp:Panel ID="pnlForm" runat="server" DefaultButton="btnSend">
                    <h2 class="title"><%: T("contact.formtitle") %></h2>
                    <asp:Literal ID="ltlErrors" runat="server" />
                    <div class="form-grid">
                        <div class="field">
                            <label for="txtName"><%: T("form.name") %> *</label>
                            <asp:TextBox ID="txtName" runat="server" MaxLength="80" autocomplete="name" required="required" />
                        </div>
                        <div class="field">
                            <label for="txtPhone"><%: T("form.phone") %> *</label>
                            <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" MaxLength="20" autocomplete="tel" dir="ltr" required="required" placeholder="05x xxx xxxx" />
                        </div>
                        <div class="field">
                            <label for="txtEmail"><%: T("form.email") %> <small>(<%: T("form.optional") %>)</small></label>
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
                            <label for="txtMessage"><%: T("form.message") %> <small>(<%: T("form.optional") %>)</small></label>
                            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="3" MaxLength="2000" />
                        </div>
                        <div class="field hp" aria-hidden="true">
                            <label for="txtWebsite">Website</label>
                            <asp:TextBox ID="txtWebsite" runat="server" tabindex="-1" autocomplete="off" />
                        </div>
                    </div>
                    <div class="letter__foot">
                        <asp:Button ID="btnSend" runat="server" CssClass="btn btn--plum" Text="" />
                        <p class="letter__privacy"><%: T("form.privacy") %></p>
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlThanks" runat="server" Visible="false" CssClass="thanks">
                    <span class="thanks__icon"><%= Icon("sparkle") %></span>
                    <h2 class="title"><%: T("form.thanks.title") %></h2>
                    <p><%: T("form.thanks.body") %></p>
                    <p class="thanks__ref"><%: T("form.thanks.ref") %>: <strong dir="ltr"><asp:Literal ID="ltlReference" runat="server" /></strong></p>
                    <asp:HyperLink ID="lnkWhatsApp" runat="server" CssClass="btn btn--plum" Target="_blank"><%= Icon("whatsapp") %> <%: T("form.thanks.whatsapp") %></asp:HyperLink>
                </asp:Panel>
            </div>
        </div>
    </section>

    <section class="section section--white journey">
        <div class="container">
            <header class="section-head section-head--center reveal">
                <p class="kicker kicker--center"><%: T("journey.eyebrow") %></p>
                <h2 class="title"><%: T("journey.title") %></h2>
            </header>
            <ol class="steps">
                <li class="reveal"><span class="steps__num" aria-hidden="true"></span><h3><%: T("journey.1.t") %></h3><p><%: T("journey.1.d") %></p></li>
                <li class="reveal"><span class="steps__num" aria-hidden="true"></span><h3><%: T("journey.2.t") %></h3><p><%: T("journey.2.d") %></p></li>
                <li class="reveal"><span class="steps__num" aria-hidden="true"></span><h3><%: T("journey.3.t") %></h3><p><%: T("journey.3.d") %></p></li>
                <li class="reveal"><span class="steps__num" aria-hidden="true"></span><h3><%: T("journey.4.t") %></h3><p><%: T("journey.4.d") %></p></li>
            </ol>
        </div>
    </section>

</asp:Content>
