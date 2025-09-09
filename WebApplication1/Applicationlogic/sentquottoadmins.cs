using System;
using System.Data;
using System.Data.SqlClient;
using WebApplication1.DataAccess;

namespace WebApplication1.Applicationlogic
{
    public class senquottoadmins
    {
        private static DataAccessLayer dal = new DataAccessLayer();

        private static string GetSupplierColumn(string supplierUsername)
        {
            switch (supplierUsername.ToLower())
            {
                case "techworld": return "TechWorld Quotation";
                case "electrocom": return "ElectroCom Quotation";
                case "gadget central": return "Gadget Central Quotation";
                default: throw new Exception("Unauthorized supplier");
            }
        }

        public static DataTable GetOrdersForSupplier(string supplierUsername)
        {
            string column = GetSupplierColumn(supplierUsername);
            string query = $"SELECT SendId, OrderDescription, [{column}] AS SupplierQuotation FROM SentQuotations";
            return dal.ExecuteDataTable(query, null);
        }

        public static void UpdateSupplierQuotation(int sendId, string supplierUsername, string quotation)
        {
            string column = GetSupplierColumn(supplierUsername);
            string query = $"UPDATE SentQuotations SET [{column}] = @quote WHERE SendId = @id";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@quote", quotation),
                new SqlParameter("@id", sendId)
            };

            dal.ExecuteNonQuery(query, parameters);
        }
    }
}
