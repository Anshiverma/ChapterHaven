<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="ChapterHaven.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="about-page">
        <!-- Hero Section -->
        <section class="about-hero">
            <div class="container">
                <h1>About ChapterHaven</h1>
                <p class="tagline">Where Stories Find Their Home</p>
            </div>
        </section>

        <!-- Our Story Section -->
        <section class="our-story">
            <div class="container">
                <div class="story-content">
                    <div class="story-text">
                        <h2>Our Story</h2>
                        <p>
                            Founded in 2024, ChapterHaven began as a small neighborhood bookstore with a big dream: 
                            to create a sanctuary for book lovers in the digital age. What started as a single shelf 
                            of carefully curated titles has grown into a comprehensive online destination for readers 
                            across India.
                        </p>
                        <p>
                            Our name, ChapterHaven, reflects our mission - to be a safe haven where every chapter 
                            of your reading journey is celebrated and every book finds its perfect reader.
                        </p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Mission Section -->
        <section class="mission-section">
            <div class="container">
                <h2>Our Mission & Values</h2>
                <div class="values-grid">
                    <div class="value-card">
                        <h3>📚 Quality</h3>
                        <p>We carefully select every book to ensure you receive only the best reading experience.</p>
                    </div>
                    <div class="value-card">
                        <h3>🤝 Community</h3>
                        <p>Building a reading community where book lovers can discover and share their passion.</p>
                    </div>
                    <div class="value-card">
                        <h3>🇮🇳 Indian Focus</h3>
                        <p>Promoting Indian authors and making literature accessible to all readers in India.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Why Choose Us -->
        <section class="why-choose-us">
            <div class="container">
                <h2>Why Choose ChapterHaven?</h2>
                <div class="features-list">
                    <div class="feature">
                        <span class="feature-icon">⭐</span>
                        <div class="feature-text">
                            <h4>Curated Collection</h4>
                            <p>Hand-picked books across genres to save you time and ensure quality</p>
                        </div>
                    </div>
                    <div class="feature">
                        <span class="feature-icon">💰</span>
                        <div class="feature-text">
                            <h4>Affordable Prices</h4>
                            <p>Competitive pricing in Indian Rupees with regular discounts and offers</p>
                        </div>
                    </div>
                    <div class="feature">
                        <span class="feature-icon">🚚</span>
                        <div class="feature-text">
                            <h4>Free Delivery</h4>
                            <p>Free shipping on orders above ₹499 across India</p>
                        </div>
                    </div>
                    <div class="feature">
                        <span class="feature-icon">🛡️</span>
                        <div class="feature-text">
                            <h4>Secure Shopping</h4>
                            <p>Safe and reliable online shopping experience</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Call to Action -->
        <section class="about-cta">
            <div class="container">
                <h2>Start Your Reading Journey Today</h2>
                <p>Explore our collection and discover your next favorite book</p>
                <a href="Default.aspx" class="cta-button">Browse Books</a>
            </div>
        </section>
    </div>
</asp:Content>