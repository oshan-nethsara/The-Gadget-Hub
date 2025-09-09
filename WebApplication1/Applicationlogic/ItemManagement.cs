using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using WebApplication1.DataAccess;

namespace WebApplication1.Applicationlogic
{
    public class ItemManagement
    {
        public void InsertDefaultItem()
        {
            SqlConnection con = new DataAccessLayer().OpenConnection();
            string insertQuery = "INSERT INTO Table_1 (itemName, categoryName) VALUES (@itemName, @categoryName)";
            SqlCommand cmd = new SqlCommand(insertQuery, con);
            cmd.Parameters.AddWithValue("@itemName", "Test Item");
            cmd.Parameters.AddWithValue("@categoryName", "Test Category");

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
        }

    }
}

