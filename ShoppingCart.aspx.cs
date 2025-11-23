using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ChapterHaven
{
    public partial class ShoppingCart : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCartItems();
            }
        }

        public string GetBookCover(string bookId)
        {
            var coverUrls = new Dictionary<string, string>
            {
                {"1", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1490528560i/4671.jpg"},
                {"2", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1553383690i/2657.jpg"},
                {"3", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1320399351i/1885.jpg"},
                {"4", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1398034300i/5107.jpg"},
                {"5", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1657781256i/61439040.jpg"},
                {"6", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1555447414i/44767458.jpg"},
                {"7", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1413706054i/18007564.jpg"},
                {"8", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1546071216i/5907.jpg"},
                {"9", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1474154022i/3.jpg"},
                {"10", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1270352123i/186074.jpg"},
                {"11", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1490903702i/22557272.jpg"},
                {"12", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1554086139i/19288043.jpg"},
                {"13", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1360564615i/36072.jpg"},
                {"14", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1655988385i/40121378.jpg"},
                {"15", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1560816565i/48855.jpg"},
                {"16", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1441287707i/634583.jpg"},
                {"17", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1327934437i/9777.jpg"},
                {"18", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1327865221i/3292885.jpg"},
                {"19", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1405545098i/41312.jpg"},
                {"20", "https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1327880245i/779265.jpg"}
            };

            return coverUrls.ContainsKey(bookId) ? coverUrls[bookId] : "https://via.placeholder.com/160x220/2c3e50/ffffff?text=BOOK";
        }

        private void LoadCartItems()
        {
            List<CartItem> cart = Session["Cart"] as List<CartItem>;

            if (cart == null || cart.Count == 0)
            {
                pnlCartItems.Visible = false;
                pnlEmptyCart.Visible = true;
                return;
            }

            pnlCartItems.Visible = true;
            pnlEmptyCart.Visible = false;

            rptCartItems.DataSource = cart;
            rptCartItems.DataBind();

            decimal totalAmount = 0;
            foreach (var item in cart)
            {
                totalAmount += item.TotalPrice;
            }

            litTotalAmount.Text = totalAmount.ToString("0");
        }

        protected void rptCartItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int bookId = Convert.ToInt32(e.CommandArgument);
            List<CartItem> cart = Session["Cart"] as List<CartItem>;

            if (cart == null) return;

            CartItem item = cart.Find(x => x.BookID == bookId);

            if (item != null)
            {
                switch (e.CommandName)
                {
                    case "Increase":
                        item.Quantity += 1;
                        break;
                    case "Decrease":
                        if (item.Quantity > 1)
                            item.Quantity -= 1;
                        else
                            cart.Remove(item);
                        break;
                    case "Remove":
                        cart.Remove(item);
                        break;
                }

                Session["Cart"] = cart;
                LoadCartItems();
                UpdateMasterCartCount();
            }
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            if (Session["Cart"] == null || ((List<CartItem>)Session["Cart"]).Count == 0)
            {
                // Show message if cart is empty
                ScriptManager.RegisterStartupScript(this, this.GetType(), "emptyCart",
                    "alert('Your cart is empty!');", true);
                return;
            }

            // Redirect to checkout page
            Response.Redirect("Checkout.aspx");
        }

        private void UpdateMasterCartCount()
        {
            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            int cartCount = 0;

            if (cart != null)
            {
                foreach (var item in cart)
                {
                    cartCount += item.Quantity;
                }
            }

            Label cartLabel = (Label)Master.FindControl("CartCount");
            if (cartLabel != null)
            {
                cartLabel.Text = cartCount.ToString();
            }
        }
    }
}