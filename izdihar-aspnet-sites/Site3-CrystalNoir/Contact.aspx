<%@ Page Language="VB" MasterPageFile="~/Site.master" AutoEventWireup="false" CodeFile="Contact.aspx.vb" Inherits="ContactPage" %>
<asp:Content ContentPlaceHolderID="MainContent" runat="server">

    <section class="contact-stage">
        <div class="contact-stage__bg" style="background-image:url('<%: GalleryAt(0).Url %>')" aria-hidden="true"></div>
        <div class="container contact-stage__grid">

            <div class="contact-stage__intro reveal">
                <p class="label"><%: T("contact.eyebrow") %></p>
                <h1 class="page-top__title"><%: T("contact.title") %></h1>
                <p class="muted"><%: T("contact.lead") %></p>
                <ul class="contact-lines">
                    <li><span><%= Icon("whatsapp") %></span><a href="<%: WhatsAppUrl() %>" target="_blank" rel="noopener" dir="ltr"><%: Venue.PhoneDisplay %></a></li>
                    <li><span><%= Icon("phone") %></span><a href="<%: TelUrl() %>" dir="ltr"><%: Venue.PhoneDisplay %></a></li>
                    <li><span><%= Icon("mail") %></span><a href="<%: MailUrl() %>"><%: Venue.Email %></a></li>
                    <li><span><%= Icon("pin") %></span><a href="<%: Venue.MapUrl %>" target="_blank" rel="noopener"><%: Venue.City %> · <%: T("contact.map") %></a></li>
                </ul>
            </div>

            <div class="glass form-glass reveal">
                <asp:Panel ID="pnlForm" runat="server" DefaultButton="btnSend">
                    <h2 class="form-glass__title"><%: T("contact.formtitle") %></h2>
                    <asp:Literal ID="ltlErrors" runat="server" />
                    <div class="form-grid">
                        <div class="fl">
                            <asp:TextBox ID="txtName" runat="server" MaxLength="80" autocomplete="name" required="required" placeholder=" " />
                            <label for="txtName"><%: T("form.name") %> *</label>
                        </div>
                        <div class="fl">
                            <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" MaxLength="20" autocomplete="tel" dir="ltr" required="required" placeholder=" " />
                            <label for="txtPhone"><%: T("form.phone") %> *</label>
                        </div>
                        <div class="fl">
                            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" MaxLength="120" autocomplete="email" dir="ltr" placeholder=" " />
                            <label for="txtEmail"><%: T("form.email") %> (<%: T("form.optional") %>)</label>
                        </div>
                        <div class="fl fl--static">
                            <asp:DropDownList ID="ddlType" runat="server" />
                            <label for="ddlType"><%: T("form.type") %></label>
                        </div>
                        <div class="fl fl--static">
                            <asp:DropDownList ID="ddlHall" runat="server" />
                            <label for="ddlHall"><%: T("form.hall") %></label>
                        </div>
                        <div class="fl fl--static">
                            <asp:TextBox ID="txtDate" runat="server" TextMode="Date" />
                            <label for="txtDate"><%: T("form.date") %></label>
                        </div>
                        <div class="fl">
                            <asp:TextBox ID="txtGuests" runat="server" TextMode="Number" min="1" max="5000" placeholder=" " />
                            <label for="txtGuests"><%: T("form.guests") %></label>
                        </div>
                        <div class="fl fl--full">
                            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="3" MaxLength="2000" placeholder=" " />
                            <label for="txtMessage"><%: T("form.message") %></label>
                        </div>
                        <div class="hp" aria-hidden="true">
                            <label for="txtWebsite">Website</label>
                            <asp:TextBox ID="txtWebsite" runat="server" tabindex="-1" autocomplete="off" />
                        </div>
                    </div>
                    <asp:Button ID="btnSend" runat="server" CssClass="btn btn--ice btn--block" Text="" />
                    <p class="muted form-glass__privacy"><%: T("form.privacy") %></p>
                </asp:Panel>

                <asp:Panel ID="pnlThanks" runat="server" Visible="false" CssClass="thanks">
                    <span class="thanks__icon"><%= Icon("sparkle") %></span>
                    <h2 class="form-glass__title"><%: T("form.thanks.title") %></h2>
                    <p class="muted"><%: T("form.thanks.body") %></p>
                    <p class="thanks__ref"><%: T("form.thanks.ref") %>: <strong dir="ltr"><asp:Literal ID="ltlReference" runat="server" /></strong></p>
                    <asp:HyperLink ID="lnkWhatsApp" runat="server" CssClass="btn btn--ice" Target="_blank"><%= Icon("whatsapp") %> <%: T("form.thanks.whatsapp") %></asp:HyperLink>
                </asp:Panel>
            </div>
        </div>
    </section>

    <section class="section section--graphite">
        <div class="container timeline-wrap">
            <header class="reveal">
                <p class="label"><%: T("journey.eyebrow") %></p>
                <h2 class="h2"><%: T("journey.title") %></h2>
            </header>
            <ol class="timeline">
                <li class="reveal"><span class="timeline__dot" aria-hidden="true"></span><h3><%: T("journey.1.t") %></h3><p><%: T("journey.1.d") %></p></li>
                <li class="reveal"><span class="timeline__dot" aria-hidden="true"></span><h3><%: T("journey.2.t") %></h3><p><%: T("journey.2.d") %></p></li>
                <li class="reveal"><span class="timeline__dot" aria-hidden="true"></span><h3><%: T("journey.3.t") %></h3><p><%: T("journey.3.d") %></p></li>
                <li class="reveal"><span class="timeline__dot" aria-hidden="true"></span><h3><%: T("journey.4.t") %></h3><p><%: T("journey.4.d") %></p></li>
            </ol>
        </div>
    </section>

</asp:Content>
