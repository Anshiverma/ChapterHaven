<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="ChapterHaven.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contact-page">
        <!-- Hero Section -->
        <section class="contact-hero">
            <div class="container">
                <h1>Contact ChapterHaven</h1>
                <p class="tagline">We'd Love to Hear From You</p>
            </div>
        </section>

        <!-- Contact Info & Form -->
        <section class="contact-content">
            <div class="container">
                <div class="contact-grid">
                    <!-- Contact Information -->
                    <div class="contact-info">
                        <h2>Get in Touch</h2>
                        <p>Have questions about our books? Need help with your order? We're here to help!</p>
                        
                        <div class="contact-details">
                            <div class="contact-item">
                                <div class="contact-icon">📧</div>
                                <div class="contact-text">
                                    <h4>Email Us</h4>
                                    <p>support@chapterhaven.com</p>
                                    <small>We'll respond within 24 hours</small>
                                </div>
                            </div>
                            
                            <div class="contact-item">
                                <div class="contact-icon">📞</div>
                                <div class="contact-text">
                                    <h4>Call Us</h4>
                                    <p>+91-1800-CHAPTER (242-7837)</p>
                                    <small>Mon-Sat: 9:00 AM - 7:00 PM</small>
                                </div>
                            </div>
                            
                            <div class="contact-item">
                                <div class="contact-icon">📍</div>
                                <div class="contact-text">
                                    <h4>Visit Us</h4>
                                    <p>ChapterHaven Bookstore<br>
                                    123 Book Street, Literary Lane<br>
                                    Mumbai, Maharashtra 400001</p>
                                </div>
                            </div>
                            
                            <div class="contact-item">
                                <div class="contact-icon">🕒</div>
                                <div class="contact-text">
                                    <h4>Store Hours</h4>
                                    <p>Monday - Saturday: 10:00 AM - 8:00 PM<br>
                                    Sunday: 11:00 AM - 6:00 PM</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Contact Form -->
                    <div class="contact-form">
                        <h2>Send us a Message</h2>
                        <div class="form-group">
                            <label for="txtName">Full Name *</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
                        </div>
                        
                        <div class="form-group">
                            <label for="txtEmail">Email Address *</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter your email"></asp:TextBox>
                        </div>
                        
                        <div class="form-group">
                            <label for="ddlSubject">Subject *</label>
                            <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">Select a subject</asp:ListItem>
                                <asp:ListItem Value="Order Help">Order Help</asp:ListItem>
                                <asp:ListItem Value="Book Inquiry">Book Inquiry</asp:ListItem>
                                <asp:ListItem Value="Shipping Question">Shipping Question</asp:ListItem>
                                <asp:ListItem Value="Return/Exchange">Return/Exchange</asp:ListItem>
                                <asp:ListItem Value="General Question">General Question</asp:ListItem>
                                <asp:ListItem Value="Feedback">Feedback</asp:ListItem>
                                <asp:ListItem Value="Other">Other</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        
                        <div class="form-group">
                            <label for="txtMessage">Message *</label>
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" 
                                Rows="5" placeholder="Tell us how we can help you..."></asp:TextBox>
                        </div>
                        
                        <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="submit-btn" OnClick="btnSubmit_Click" />
                        
                        <asp:Label ID="lblMessage" runat="server" CssClass="message-label" Visible="false"></asp:Label>
                    </div>
                </div>
            </div>
        </section>

        <!-- FAQ Section -->
        <section class="faq-section">
            <div class="container">
                <h2>Frequently Asked Questions</h2>
                <div class="faq-grid">
                    <div class="faq-item">
                        <h4>📦 How long does shipping take?</h4>
                        <p>Standard shipping takes 3-5 business days. Express shipping is available for delivery within 2 days.</p>
                    </div>
                    
                    <div class="faq-item">
                        <h4>🔄 What is your return policy?</h4>
                        <p>You can return books within 15 days of delivery if they're in original condition.</p>
                    </div>
                    
                    <div class="faq-item">
                        <h4>🚚 Is delivery free?</h4>
                        <p>Yes! We offer free delivery on all orders above ₹499 across India.</p>
                    </div>
                    
                    <div class="faq-item">
                        <h4>📚 Do you have physical stores?</h4>
                        <p>Currently we're online-only, but we're planning to open physical stores soon!</p>
                    </div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>