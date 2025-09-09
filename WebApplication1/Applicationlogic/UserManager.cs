using System;
using System.Data.SqlClient;
using WebApplication1.DataAccess;

namespace WebApplication1.Applicationlogic
{
    public class UserManager
    {
        public string RegisterUser(string username, string password)
        {
            try
            {
                var db = new DataAccessLayer();
                using (SqlConnection conn = db.OpenConnection())
                {
                    string query = "INSERT INTO [User] (Username, Password, Role) VALUES (@username, @password ,@role)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        
                        cmd.Parameters.AddWithValue("@username", username);
                        cmd.Parameters.AddWithValue("@password", password);
                        cmd.Parameters.AddWithValue("@role", "user");

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                return "success";
            }
            catch (Exception ex)
            {
                return "error: " + ex.Message;
            }
        }
    }
}
