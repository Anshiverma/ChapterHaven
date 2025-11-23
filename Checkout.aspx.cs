using System;
using System.Collections.Generic;
using System.Web.UI;

namespace ChapterHaven
{
    public partial class Checkout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Cart"] == null || ((List<CartItem>)Session["Cart"]).Count == 0)
                {
                    Response.Redirect("ShoppingCart.aspx");
                    return;
                }

                LoadOrderSummary();
            }
        }

        private void LoadOrderSummary()
        {
            List<CartItem> cart = (List<CartItem>)Session["Cart"];
            rptOrderItems.DataSource = cart;
            rptOrderItems.DataBind();

            decimal subtotal = CalculateSubtotal(cart);
            decimal delivery = subtotal > 499 ? 0 : 40;
            decimal total = subtotal + delivery;

            // Display UPI amount
            litUPIAmount.Text = total.ToString("0");
        }

        private decimal CalculateSubtotal(List<CartItem> cart)
        {
            decimal subtotal = 0;
            foreach (var item in cart)
            {
                subtotal += item.TotalPrice;
            }
            return subtotal;
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            // Clear the cart properly
            if (Session["Cart"] != null)
            {
                List<CartItem> cart = Session["Cart"] as List<CartItem>;
                if (cart != null)
                {
                    cart.Clear();
                }
            }
            Session["CartCount"] = "0";

            // Show success message
            string message = "";
            if (rbCash.Checked)
            {
                message = "💰 Cash on Delivery Selected!<br>" +
                         "Your order has been placed successfully.<br>" +
                         "Please keep cash ready for delivery.<br>" +
                         "Thank you for shopping with ChapterHaven! 📚";
            }
            else if (rbUPI.Checked)
            {
                message = "✅ UPI Payment Successful!<br>" +
                         "Your order has been confirmed.<br>" +
                         "You will receive your books soon.<br>" +
                         "Thank you for shopping with ChapterHaven! 📚";
            }

            ShowSuccessMessage(message);
        }

        private void ShowSuccessMessage(string message)
        {
            // Clear the entire page and show success message
            Page.Controls.Clear();

            string successHTML = $@"
    <!DOCTYPE html>
    <html>
    <head>
        <title>Order Confirmed - ChapterHaven</title>
        <style>
            body {{
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                margin: 0;
                padding: 0;
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }}
            .success-container {{
                background: white;
                padding: 50px;
                border-radius: 20px;
                box-shadow: 0 20px 40px rgba(0,0,0,0.1);
                text-align: center;
                max-width: 500px;
                margin: 20px;
            }}
            .success-icon {{
                font-size: 80px;
                margin-bottom: 20px;
            }}
            .success-title {{
                color: #27ae60;
                font-size: 32px;
                margin-bottom: 20px;
                font-weight: 300;
            }}
            .success-message {{
                color: #555;
                font-size: 18px;
                line-height: 1.6;
                margin-bottom: 25px;
            }}
            .order-number {{
                background: #f8f9fa;
                padding: 15px;
                border-radius: 10px;
                font-weight: 600;
                color: #2c3e50;
                margin-bottom: 30px;
                font-size: 16px;
            }}
            .continue-btn {{
                background: #3498db;
                color: white;
                padding: 15px 40px;
                text-decoration: none;
                border-radius: 25px;
                font-weight: 600;
                font-size: 16px;
                transition: all 0.3s ease;
                display: inline-block;
            }}
            .continue-btn:hover {{
                background: #2980b9;
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(52, 152, 219, 0.4);
            }}
        </style>
    </head>
    <body>
        <div class='success-container'>
            <div class='success-icon'>🎉</div>
            <h1 class='success-title'>Order Confirmed!</h1>
            <div class='success-message'>{message}</div>
            <div class='order-number'>Order #: CH{DateTime.Now:yyyyMMddHHmmss}</div>
            <a href='Default.aspx' class='continue-btn'>Continue Shopping</a>
        </div>
    </body>
    </html>";

            // Add success message as the entire page content
            Page.Controls.Add(new LiteralControl(successHTML));
        }
    }
}