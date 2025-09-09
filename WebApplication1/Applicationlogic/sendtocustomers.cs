using System.Data;
using System.Data.SqlClient;
using WebApplication1.DataAccess;

namespace WebApplication1.Applicationlogic
{
    public class sendtocustomerslogic
    {
        private readonly DataAccessLayer dal = new DataAccessLayer();

        public DataTable GetCustomerSendOrders()
        {
            string query = "SELECT SendID, OrderDescription, FinalPrice FROM SentQuotations";
            return dal.ExecuteDataTable(query, null);
        }

        public void UpdateFinalPrice(int sendID, string newPrice)
        {
            string query = "UPDATE SentQuotations SET FinalPrice = @FinalPrice WHERE SendID = @SendID";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@FinalPrice", newPrice),
                new SqlParameter("@SendID", sendID)
            };

            dal.ExecuteNonQuery(query, parameters);
        }
    }
}
