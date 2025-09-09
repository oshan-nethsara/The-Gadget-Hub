using System.Data;
using System.Data.SqlClient;
using WebApplication1.DataAccess;

namespace WebApplication1.Applicationlogic
{
    public class SentQuotToSuppliers
    {
        DataAccessLayer dal = new DataAccessLayer();

        public DataTable GetAllSentQuotations()
        {
            string query = "SELECT * FROM SentQuotations";
            return dal.ExecuteDataTable(query, null);
        }

        public void InsertOrder(string orderDescription)
        {
            string query = "INSERT INTO SentQuotations (OrderDescription) VALUES (@OrderDescription)";
            SqlParameter[] parameters = {
                new SqlParameter("@OrderDescription", orderDescription)
            };
            dal.ExecuteNonQuery(query, parameters);
        }

        public void DeleteOrder(int id)
        {
            string query = "DELETE FROM SentQuotations WHERE SendId = @SendId";
            SqlParameter[] parameters = {
                new SqlParameter("@SendId", id)
            };
            dal.ExecuteNonQuery(query, parameters);
        }
    }
}
