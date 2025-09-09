using System;
using System.Data.SqlClient;
using WebApplication1.DataAccess;

namespace WebApplication1.Applicationlogic
{
    public class UserLogin
    {
        public static string ValidateUser(string username, string password)
        {
            string query = "SELECT Role FROM [User] WHERE Username = @Username AND Password = @Password";
            SqlParameter[] parameters = new SqlParameter[]
            {
        new SqlParameter("@Username", username),
        new SqlParameter("@Password", password)
            };

            DataAccessLayer dal = new DataAccessLayer();
            object result = dal.ExecuteScalar(query, parameters);

            if (result != null && result != DBNull.Value)
            {
                return result.ToString(); 
            }

            return null; 
        }

    }
}
