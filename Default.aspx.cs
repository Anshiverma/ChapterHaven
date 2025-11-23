using System;
using System.Web.UI;
using System.Collections.Generic;
using System.Web.UI.WebControls;
using System.Linq;

namespace ChapterHaven
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string category = Request.QueryString["category"];
                LoadFeaturedBooks(category);
                UpdateCartCount();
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

        private void LoadFeaturedBooks(string category = null)
        {
            try
            {
                var allBooks = new[]
                {
                    new { BookID = 1, Title = "The Great Gatsby", Author = "F. Scott Fitzgerald", Price = 499, StockQuantity = 25, Category = "Fiction" },
                    new { BookID = 2, Title = "To Kill a Mockingbird", Author = "Harper Lee", Price = 599, StockQuantity = 30, Category = "Fiction" },
                    new { BookID = 3, Title = "Pride and Prejudice", Author = "Jane Austen", Price = 449, StockQuantity = 15, Category = "Fiction" },
                    new { BookID = 4, Title = "The Catcher in the Rye", Author = "J.D. Salinger", Price = 399, StockQuantity = 22, Category = "Fiction" },
                    new { BookID = 5, Title = "1984", Author = "George Orwell", Price = 399, StockQuantity = 20, Category = "Science Fiction" },
                    new { BookID = 6, Title = "Dune", Author = "Frank Herbert", Price = 699, StockQuantity = 12, Category = "Science Fiction" },
                    new { BookID = 7, Title = "The Martian", Author = "Andy Weir", Price = 549, StockQuantity = 18, Category = "Science Fiction" },
                    new { BookID = 8, Title = "The Hobbit", Author = "J.R.R. Tolkien", Price = 699, StockQuantity = 18, Category = "Fantasy" },
                    new { BookID = 9, Title = "Harry Potter and the Sorcerer's Stone", Author = "J.K. Rowling", Price = 799, StockQuantity = 35, Category = "Fantasy" },
                    new { BookID = 10, Title = "The Name of the Wind", Author = "Patrick Rothfuss", Price = 649, StockQuantity = 14, Category = "Fantasy" },
                    new { BookID = 11, Title = "The Girl on the Train", Author = "Paula Hawkins", Price = 449, StockQuantity = 28, Category = "Mystery" },
                    new { BookID = 12, Title = "Gone Girl", Author = "Gillian Flynn", Price = 499, StockQuantity = 24, Category = "Thriller" },
                    new { BookID = 13, Title = "The 7 Habits of Highly Effective People", Author = "Stephen R. Covey", Price = 599, StockQuantity = 40, Category = "Self Help" },
                    new { BookID = 14, Title = "Atomic Habits", Author = "James Clear", Price = 499, StockQuantity = 50, Category = "Self Help" },
                    new { BookID = 15, Title = "The Diary of a Young Girl", Author = "Anne Frank", Price = 349, StockQuantity = 20, Category = "Biography" },
                    new { BookID = 16, Title = "Wings of Fire", Author = "A.P.J. Abdul Kalam", Price = 299, StockQuantity = 45, Category = "Biography" },
                    new { BookID = 17, Title = "The God of Small Things", Author = "Arundhati Roy", Price = 549, StockQuantity = 22, Category = "Indian Authors" },
                    new { BookID = 18, Title = "The White Tiger", Author = "Aravind Adiga", Price = 449, StockQuantity = 25, Category = "Indian Authors" },
                    new { BookID = 19, Title = "A Suitable Boy", Author = "Vikram Seth", Price = 899, StockQuantity = 15, Category = "Indian Authors" },
                    new { BookID = 20, Title = "The Palace of Illusions", Author = "Chitra Banerjee Divakaruni", Price = 499, StockQuantity = 30, Category = "Indian Authors" }
                };

                var booksToShow = allBooks;
                if (!string.IsNullOrEmpty(category))
                {
                    booksToShow = allBooks.Where(b => b.Category == category).ToArray();
                }

                FeaturedBooksRepeater.DataSource = booksToShow;
                FeaturedBooksRepeater.DataBind();
            }
            catch (Exception ex)
            {
                lblMainMessage.Text = "Error loading books: " + ex.Message;
                lblMainMessage.Visible = true;
            }
        }

        protected void FeaturedBooksRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                int bookId = Convert.ToInt32(e.CommandArgument);
                AddToCart(bookId, e.Item);
            }
        }

        private void AddToCart(int bookId, RepeaterItem item)
        {
            try
            {
                List<CartItem> cart = Session["Cart"] as List<CartItem> ?? new List<CartItem>();

                CartItem existingItem = cart.Find(x => x.BookID == bookId);

                if (existingItem != null)
                {
                    existingItem.Quantity += 1;
                }
                else
                {
                    var books = GetSampleBooks();
                    var book = books.Find(b => b.BookID == bookId);

                    if (book != null)
                    {
                        cart.Add(new CartItem
                        {
                            BookID = book.BookID,
                            Title = book.Title,
                            Author = book.Author,
                            Price = book.Price,
                            Quantity = 1
                        });
                    }
                }

                Session["Cart"] = cart;
                UpdateCartCount();

                Label lblBookMessage = (Label)item.FindControl("lblBookMessage");
                if (lblBookMessage != null)
                {
                    lblBookMessage.Text = "✅ Added to cart!";
                    lblBookMessage.Visible = true;
                }

                lblMainMessage.Text = "";
                lblMainMessage.Visible = false;
            }
            catch (Exception ex)
            {
                Label lblBookMessage = (Label)item.FindControl("lblBookMessage");
                if (lblBookMessage != null)
                {
                    lblBookMessage.Text = "Error adding to cart";
                    lblBookMessage.Visible = true;
                }
            }
        }

        private List<Book> GetSampleBooks()
        {
            return new List<Book>
            {
                new Book { BookID = 1, Title = "The Great Gatsby", Author = "F. Scott Fitzgerald", Price = 499 },
                new Book { BookID = 2, Title = "To Kill a Mockingbird", Author = "Harper Lee", Price = 599 },
                new Book { BookID = 3, Title = "Pride and Prejudice", Author = "Jane Austen", Price = 449 },
                new Book { BookID = 4, Title = "The Catcher in the Rye", Author = "J.D. Salinger", Price = 399 },
                new Book { BookID = 5, Title = "1984", Author = "George Orwell", Price = 399 },
                new Book { BookID = 6, Title = "Dune", Author = "Frank Herbert", Price = 699 },
                new Book { BookID = 7, Title = "The Martian", Author = "Andy Weir", Price = 549 },
                new Book { BookID = 8, Title = "The Hobbit", Author = "J.R.R. Tolkien", Price = 699 },
                new Book { BookID = 9, Title = "Harry Potter and the Sorcerer's Stone", Author = "J.K. Rowling", Price = 799 },
                new Book { BookID = 10, Title = "The Name of the Wind", Author = "Patrick Rothfuss", Price = 649 },
                new Book { BookID = 11, Title = "The Girl on the Train", Author = "Paula Hawkins", Price = 449 },
                new Book { BookID = 12, Title = "Gone Girl", Author = "Gillian Flynn", Price = 499 },
                new Book { BookID = 13, Title = "The 7 Habits of Highly Effective People", Author = "Stephen R. Covey", Price = 599 },
                new Book { BookID = 14, Title = "Atomic Habits", Author = "James Clear", Price = 499 },
                new Book { BookID = 15, Title = "The Diary of a Young Girl", Author = "Anne Frank", Price = 349 },
                new Book { BookID = 16, Title = "Wings of Fire", Author = "A.P.J. Abdul Kalam", Price = 299 },
                new Book { BookID = 17, Title = "The God of Small Things", Author = "Arundhati Roy", Price = 549 },
                new Book { BookID = 18, Title = "The White Tiger", Author = "Aravind Adiga", Price = 449 },
                new Book { BookID = 19, Title = "A Suitable Boy", Author = "Vikram Seth", Price = 899 },
                new Book { BookID = 20, Title = "The Palace of Illusions", Author = "Chitra Banerjee Divakaruni", Price = 499 }
            };
        }

        private void UpdateCartCount()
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

    public class CartItem
    {
        public int BookID { get; set; }
        public string Title { get; set; }
        public string Author { get; set; }
        public decimal Price { get; set; }
        public int Quantity { get; set; }
        public decimal TotalPrice => Price * Quantity;
    }

    public class Book
    {
        public int BookID { get; set; }
        public string Title { get; set; }
        public string Author { get; set; }
        public decimal Price { get; set; }
        public int StockQuantity { get; set; }
        public string Category { get; set; }
    }
}