<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="ChapterHaven.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="checkout-page">
        <!-- Progress Steps -->
        <div class="checkout-steps">
            <div class="container">
                <div class="steps">
                    <div class="step completed">1. Cart</div>
                    <div class="step active">2. Payment</div>
                    <div class="step">3. Confirmation</div>
                </div>
            </div>
        </div>

        <div class="container">
            <div class="checkout-grid" id="checkoutGrid" runat="server">
                <!-- Left Side - Order Items -->
                <div class="order-items-section">
                    <h2>Your Order</h2>
                    <asp:Repeater ID="rptOrderItems" runat="server">
                        <ItemTemplate>
                            <div class="order-item">
                                <div class="item-details">
                                    <h4><%# Eval("Title") %></h4>
                                    <p class="author">by <%# Eval("Author") %></p>
                                    <div class="item-price">
                                        <span class="quantity">Qty: <%# Eval("Quantity") %></span>
                                        <span class="price">₹<%# Eval("TotalPrice", "{0:0}") %></span>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Right Side - Payment -->
                <div class="payment-section">
                    <h2>Select Payment Method</h2>
                    
                    <!-- Cash on Delivery -->
                    <div class="payment-method">
                        <label class="payment-option">
                            <asp:RadioButton ID="rbCash" runat="server" GroupName="Payment" Checked="true" />
                            <span class="payment-content">
                                <span class="payment-icon">💵</span>
                                <span class="payment-text">
                                    <strong>Cash on Delivery</strong>
                                    <span>Pay cash when your order is delivered</span>
                                </span>
                            </span>
                        </label>
                    </div>

                    <!-- UPI Payment -->
                    <div class="payment-method">
                        <label class="payment-option">
                            <asp:RadioButton ID="rbUPI" runat="server" GroupName="Payment" />
                            <span class="payment-content">
                                <span class="payment-icon">📱</span>
                                <span class="payment-text">
                                    <strong>UPI Payment</strong>
                                    <span>Pay using UPI apps like Google Pay, PhonePe</span>
                                </span>
                            </span>
                        </label>
                        
                        <!-- UPI QR Code Section -->
                        <div class="upi-qr-section" id="upiQRSection" style="display: none;">
                            <div class="qr-container">
                                <h4>Scan QR Code to Pay</h4>
                                <div class="qr-code">
                                    <img src="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=UPIID@paytm&format=png" 
                                         alt="UPI QR Code" class="qr-image" />
                                </div>
                                <div class="upi-details">
                                    <p><strong>UPI ID:</strong> chapterhaven@paytm</p>
                                    <p><strong>Amount:</strong> ₹<asp:Literal ID="litUPIAmount" runat="server"></asp:Literal></p>
                                    <p class="note">📱 Scan with any UPI app to complete payment</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Success Panel -->
                    <asp:Panel ID="successPanel" runat="server" Visible="false">
                    </asp:Panel>

                    <!-- Place Order Button -->
                    <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" CssClass="place-order-btn" OnClick="btnPlaceOrder_Click" />
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const cashRadio = document.getElementById('<%= rbCash.ClientID %>');
            const upiRadio = document.getElementById('<%= rbUPI.ClientID %>');
            const upiQRSection = document.getElementById('upiQRSection');

            if (cashRadio && upiRadio && upiQRSection) {
                cashRadio.addEventListener('change', function () {
                    upiQRSection.style.display = 'none';
                });

                upiRadio.addEventListener('change', function () {
                    upiQRSection.style.display = 'block';
                });
                
                // Hide QR by default
                upiQRSection.style.display = 'none';
            }
        });
    </script>
</asp:Content>