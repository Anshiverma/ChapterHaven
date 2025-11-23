using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace ChapterHaven
{
    public partial class SetupDatabase : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSetup_Click(object sender, EventArgs e)
        {
            try
            {
                // SIMPLE connection string
                string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=master;Integrated Security=True";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // Create database if it doesn't exist
                    string createDb = @"
                        IF NOT EXISTS(SELECT * FROM sys.databases WHERE name = 'ChapterHaven')
                        BEGIN
                            CREATE DATABASE ChapterHaven
                        END";

                    using (SqlCommand cmd = new SqlCommand(createDb, conn))
                    {
                        cmd.ExecuteNonQuery();
                    }
                }

                // Now connect to our new database
                connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=ChapterHaven;Integrated Security=True";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // Create Books table
                    string createBooks = @"
                        IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Books' AND xtype='U')
                        CREATE TABLE Books (
                            BookID INT IDENTITY(1,1) PRIMARY KEY,
                            Title NVARCHAR(255) NOT NULL,
                            Author NVARCHAR(255) NOT NULL,
                            Price DECIMAL(10,2) NOT NULL,
                            StockQuantity INT NOT NULL,
                            Category NVARCHAR(100),
                            ImageURL NVARCHAR(255)
                        )";

                    SqlCommand cmd = new SqlCommand(createBooks, conn);
                    cmd.ExecuteNonQuery();

                    // Insert sample books
                    string insertBooks = @"
                        IF NOT EXISTS (SELECT * FROM Books WHERE Title = 'The Great Gatsby')
                        INSERT INTO Books (Title, Author, Price, StockQuantity, Category, ImageURL) 
                        VALUES 
                        ('The Great Gatsby', 'F. Scott Fitzgerald', 12.99, 25, 'Fiction', '/Images/Books/default-book.png'),
                        ('To Kill a Mockingbird', 'Harper Lee', 14.99, 30, 'Fiction', '/Images/Books/default-book.png'),
                        ('1984', 'George Orwell', 10.99, 20, 'Science Fiction', '/Images/Books/default-book.png')";

                    cmd = new SqlCommand(insertBooks, conn);
                    cmd.ExecuteNonQuery();

                    lblMessage.Text = "✅ SUCCESS! Database and tables created!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "❌ Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}