using System.Data;
using System.Data.SqlClient;
using WebApplication1.DataAccess;

namespace WebApplication1.Applicationlogic
{
    public class QuotationManager
    {
        public void SubmitCustomerQuotation(string customerUsername, int productId, int quantity)
        {
            DataAccessLayer db = new DataAccessLayer();
            string query = "INSERT INTO Quotations (CustomerUsername, ProductId, Quantity, Status) VALUES (@user, @pid, @qty, 'Pending')";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@user", customerUsername),
                new SqlParameter("@pid", productId),
                new SqlParameter("@qty", quantity)
            };

            db.ExecuteNonQuery(query, parameters);
        }
    }
}
