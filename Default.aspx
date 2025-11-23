<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ChapterHaven._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .hero {
            background: linear-gradient(135deg, rgba(44, 62, 80, 0.9), rgba(52, 152, 219, 0.8)), url('https://images.unsplash.com/photo-1507842217343-583bb7270b66?ixlib=rb-4.0.3') center/cover;
            color: white;
            text-align: center;
            padding: 8rem 2rem 6rem;
            position: relative;
            overflow: hidden;
        }

        .store-brand {
            margin-bottom: 2rem;
        }

        .store-name {
            font-size: 4.5rem;
            font-weight: 800;
            margin-bottom: 0.5rem;
            text-shadow: 3px 3px 6px rgba(0,0,0,0.5);
            background: linear-gradient(45deg, #fff, #e74c3c);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .store-tagline {
            font-size: 1.5rem;
            font-weight: 300;
            margin-bottom: 2rem;
            opacity: 0.9;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.5);
        }

        .hero h1 {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
            font-weight: 600;
        }

        .hero p {
            font-size: 1.4rem;
            margin-bottom: 3rem;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.6;
            opacity: 0.95;
        }

        .features {
            background: white;
            padding: 4rem 2rem;
            text-align: center;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            max-width: 1200px;
            margin: 3rem auto 0;
        }

        .feature-card {
            padding: 2rem;
            background: #f8f9fa;
            border-radius: 15px;
            transition: transform 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-5px);
        }

        .feature-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
        }

        .featured-books {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 5rem 2rem;
            text-align: center;
        }

        .section-title {
            font-size: 3rem;
            margin-bottom: 1rem;
            font-weight: 700;
        }

        .section-subtitle {
            font-size: 1.3rem;
            margin-bottom: 3rem;
            opacity: 0.9;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        .books-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2.5rem;
            margin-top: 3rem;
            max-width: 1400px;
            margin-left: auto;
            margin-right: auto;
        }

        .book-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .book-card:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 15px 40px rgba(0,0,0,0.2);
            background: rgba(255, 255, 255, 0.15);
        }

        .book-cover {
            width: 160px;
            height: 220px;
            margin: 0 auto 1.5rem;
            border-radius: 8px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.4);
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            border: 3px solid white;
            transition: all 0.3s ease;
        }

        .book-card:hover .book-cover {
            transform: scale(1.05);
            box-shadow: 0 12px 30px rgba(0,0,0,0.5);
        }

        .book-title {
            font-size: 1.3rem;
            font-weight: bold;
            margin-bottom: 0.5rem;
            color: white;
            height: auto;
            overflow: visible;
            min-height: 3.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            line-height: 1.4;
        }

        .book-author {
            color: rgba(255,255,255,0.8);
            margin-bottom: 1rem;
            font-style: italic;
            font-size: 1rem;
        }

        .book-price {
            font-size: 1.5rem;
            font-weight: bold;
            color: #f1c40f;
            margin-bottom: 1.5rem;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.3);
        }

        .add-to-cart-btn {
            background: linear-gradient(45deg, #e74c3c, #c0392b);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 25px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
            width: 100%;
            font-size: 1rem;
            margin-top: 0.5rem;
        }

        .add-to-cart-btn:hover {
            background: linear-gradient(45deg, #c0392b, #a93226);
            transform: translateY(-2px);
        }

        .success-message {
            color: #f1c40f;
            font-weight: bold;
            margin-top: 10px;
            display: block;
            font-size: 0.9rem;
        }

        .categories {
            background: #2c3e50;
            color: white;
            padding: 5rem 2rem;
            text-align: center;
        }

        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 2rem;
            max-width: 1200px;
            margin: 3rem auto 0;
        }

        .category-card {
            background: rgba(255,255,255,0.1);
            padding: 2.5rem 1rem;
            text-align: center;
            border-radius: 15px;
            transition: all 0.3s ease;
            cursor: pointer;
            border: 1px solid rgba(255,255,255,0.2);
        }

        .category-card:hover {
            background: rgba(255,255,255,0.2);
            transform: translateY(-5px);
        }

        @media (max-width: 768px) {
            .store-name {
                font-size: 3rem;
            }
            
            .hero h1 {
                font-size: 2.2rem;
            }
            
            .hero p {
                font-size: 1.2rem;
            }
            
            .section-title {
                font-size: 2.5rem;
            }
            
            .book-cover {
                width: 140px;
                height: 200px;
            }
        }
    </style>

    <!-- Hero Section with Centered Brand -->
    <section class="hero">
        <div class="store-brand">
            <div class="store-name">ChapterHaven</div>
            <div class="store-tagline">Where Stories Come to Life</div>
        </div>
        
        <h1>Discover Your Next Favorite Book</h1>
        <p>Explore our vast collection of books across all genres. From timeless classics to modern bestsellers, your next great read is just a click away.</p>
    </section>

    <!-- Features Section -->
    <section class="features">
        <h2 class="section-title" style="color: #2c3e50;">Why Choose ChapterHaven?</h2>
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">📚</div>
                <h3>20,000+ Books</h3>
                <p>Largest collection of books in India</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🚚</div>
                <h3>Free Delivery</h3>
                <p>Free shipping on orders above ₹499</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">⭐</div>
                <h3>Curated Selection</h3>
                <p>Hand-picked books by our experts</p>
            </div>
        </div>
    </section>

    <!-- Main Message Label -->
    <asp:Label ID="lblMainMessage" runat="server" CssClass="main-message" Visible="false"></asp:Label>

    <!-- Featured Books Section -->
    <section class="featured-books" id="featured-books">
        <h2 class="section-title">Featured Books</h2>
        <p class="section-subtitle">Handpicked selections from our bestselling collection</p>
        
        <div class="books-grid">
            <asp:Repeater ID="FeaturedBooksRepeater" runat="server" OnItemCommand="FeaturedBooksRepeater_ItemCommand">
                <ItemTemplate>
                    <div class="book-card">
                        <div class="book-cover" style='background-image: url("<%# GetBookCover(Eval("BookID").ToString()) %>")'></div>
                        <h3 class="book-title"><%# Eval("Title") %></h3>
                        <p class="book-author">by <%# Eval("Author") %></p>
                        <p class="book-price">₹<%# Eval("Price") %></p>
                        
                        <!-- Only Add to Cart Button - Clean and Simple -->
                        <asp:Button ID="btnAddToCart" runat="server" 
                                  Text="Add to Cart" 
                                  CssClass="add-to-cart-btn"
                                  CommandName="AddToCart"
                                  CommandArgument='<%# Eval("BookID") %>' />
                        
                        <!-- Success message placeholder -->
                        <asp:Label ID="lblBookMessage" runat="server" 
                                 CssClass="success-message" 
                                 Visible="false"></asp:Label>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="categories">
        <h2 class="section-title" style="color: white;">Browse Categories</h2>
        <p class="section-subtitle" style="color: rgba(255,255,255,0.8);">Find your next read by category</p>
        
        <div class="categories-grid">
            <div class="category-card" onclick="filterCategory('Fiction')">
                <h3>📖 Fiction</h3>
            </div>
            <div class="category-card" onclick="filterCategory('Science Fiction')">
                <h3>🚀 Sci-Fi</h3>
            </div>
            <div class="category-card" onclick="filterCategory('Mystery')">
                <h3>🕵️ Mystery</h3>
            </div>
            <div class="category-card" onclick="filterCategory('Biography')">
                <h3>📝 Biography</h3>
            </div>
            <div class="category-card" onclick="filterCategory('Self Help')">
                <h3>💪 Self Help</h3>
            </div>
            <div class="category-card" onclick="filterCategory('Indian Authors')">
                <h3>🇮🇳 Indian Authors</h3>
            </div>
        </div>
    </section>

    <script>
        function filterCategory(category) {
            // Redirect to same page with category filter
            window.location.href = 'Default.aspx?category=' + encodeURIComponent(category);
        }
    </script>
</asp:Content>