<%@ Page Title="Shopping Cart" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShoppingCart.aspx.cs" Inherits="ChapterHaven.ShoppingCart" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .cart-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .cart-title {
            font-size: 2.5rem;
            color: #2c3e50;
            margin-bottom: 2rem;
            text-align: center;
        }

        .cart-table {
            width: 100%;
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            overflow: hidden;
            margin-bottom: 2rem;
        }

        .cart-header {
            background: #34495e;
            color: white;
            padding: 1rem;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr 1fr;
            gap: 1rem;
            font-weight: bold;
        }

        .cart-item {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr 1fr;
            gap: 1rem;
            padding: 1rem;
            border-bottom: 1px solid #ecf0f1;
            align-items: center;
        }

        .cart-item:last-child {
            border-bottom: none;
        }

        .item-info {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .item-cover {
            width: 60px;
            height: 80px;
            background-size: cover;
            background-position: center;
            border-radius: 5px;
            border: 1px solid #ddd;
        }

        .item-details h4 {
            margin: 0;
            color: #2c3e50;
            font-size: 1.1rem;
        }

        .item-details p {
            margin: 0;
            color: #7f8c8d;
            font-size: 0.9rem;
        }

        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .quantity-btn {
            background: #3498db;
            color: white;
            border: none;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            cursor: pointer;
            font-weight: bold;
        }

        .quantity-btn:hover {
            background: #2980b9;
        }

        .quantity-input {
            width: 50px;
            text-align: center;
            border: 1px solid #bdc3c7;
            border-radius: 5px;
            padding: 5px;
        }

        .remove-btn {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 0.9rem;
        }

        .remove-btn:hover {
            background: #c0392b;
        }

        .price {
            font-weight: bold;
            color: #2c3e50;
            font-size: 1.1rem;
        }

        .cart-summary {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
        }

        .total-amount {
            font-size: 2rem;
            color: #e74c3c;
            font-weight: bold;
            margin: 1rem 0;
        }

        .cart-actions {
            display: flex;
            gap: 1rem;
            justify-content: center;
            margin-top: 2rem;
        }

        .continue-shopping {
            background: #3498db;
            color: white;
            padding: 12px 30px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }

        .continue-shopping:hover {
            background: #2980b9;
            color: white;
            text-decoration: none;
        }

        .checkout-btn {
            background: #27ae60;
            color: white;
            padding: 12px 30px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            border: none;
            cursor: pointer;
            font-size: 1rem;
        }

        .checkout-btn:hover {
            background: #219652;
        }

        .empty-cart {
            text-align: center;
            padding: 4rem;
            color: #7f8c8d;
        }

        .empty-cart h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
        }

        @media (max-width: 768px) {
            .cart-header, .cart-item {
                grid-template-columns: 1fr;
                gap: 0.5rem;
                text-align: center;
            }
            
            .item-info {
                flex-direction: column;
                text-align: center;
            }
            
            .cart-actions {
                flex-direction: column;
            }
        }
    </style>

    <div class="cart-container">
        <h1 class="cart-title">🛒 Your Shopping Cart</h1>
        
        <asp:Panel ID="pnlCartItems" runat="server" Visible="false">
            <div class="cart-table">
                <div class="cart-header">
                    <div>Book Details</div>
                    <div>Price</div>
                    <div>Quantity</div>
                    <div>Total</div>
                    <div>Action</div>
                </div>
                
                <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                    <ItemTemplate>
                        <div class="cart-item">
                            <div class="item-info">
                                <div class="item-cover" style='background-image: url("<%# GetBookCover(Eval("BookID").ToString()) %>")'></div>
                                <div class="item-details">
                                    <h4><%# Eval("Title") %></h4>
                                    <p>by <%# Eval("Author") %></p>
                                </div>
                            </div>
                            <div class="price">₹<%# Eval("Price", "{0:0}") %></div>
                            <div class="quantity-controls">
                                <asp:Button ID="btnDecrease" runat="server" Text="-" CommandName="Decrease" 
                                          CommandArgument='<%# Eval("BookID") %>' CssClass="quantity-btn" />
                                <asp:TextBox ID="txtQuantity" runat="server" Text='<%# Eval("Quantity") %>' 
                                           CssClass="quantity-input" ReadOnly="true" />
                                <asp:Button ID="btnIncrease" runat="server" Text="+" CommandName="Increase" 
                                          CommandArgument='<%# Eval("BookID") %>' CssClass="quantity-btn" />
                            </div>
                            <div class="price">₹<%# Eval("TotalPrice", "{0:0}") %></div>
                            <div>
                                <asp:Button ID="btnRemove" runat="server" Text="Remove" CommandName="Remove" 
                                          CommandArgument='<%# Eval("BookID") %>' CssClass="remove-btn" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div class="cart-summary">
                <h3>Cart Summary</h3>
                <div class="total-amount">Total: ₹<asp:Literal ID="litTotalAmount" runat="server" Text="0" /></div>
                
                <div class="cart-actions">
                    <a href="Default.aspx" class="continue-shopping">← Continue Shopping</a>
                    <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Payment" 
                        CssClass="checkout-btn" OnClick="btnCheckout_Click" />
                </div>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false">
            <div class="empty-cart">
                <h3>📚 Your cart is empty</h3>
                <p>Looks like you haven't added any books yet.</p>
                <a href="Default.aspx" class="continue-shopping">Browse Books</a>
            </div>
        </asp:Panel>
    </div>
</asp:Content>