using System.Data;
using System.Data.SqlClient;
using WebApplication1.DataAccess;

namespace WebApplication1.Applicationlogic
{
    public class ProductManager
    {
        public DataTable GetAllProducts()
        {
            string query = "SELECT * FROM Products";
            DataAccessLayer dal = new DataAccessLayer();
            return dal.ExecuteDataTable(query, null);
        }

        public DataTable GetProductsByCategory(string category)
        {
            string query = "SELECT * FROM Products WHERE Category = @Category";
            SqlParameter[] parameters = {
            new SqlParameter("@Category", category)
        };
            DataAccessLayer dal = new DataAccessLayer();
            return dal.ExecuteDataTable(query, parameters);
        }
    }

}
