using System.Configuration;
using System.Data.SqlClient;

namespace FlipkartClone.DAL
{
    public static class DbConnectionFactory
    {
        public static SqlConnection CreateConnection()
        {
            string connectionString = ConfigurationManager
                .ConnectionStrings["DefaultConnection"]
                .ConnectionString;

            return new SqlConnection(connectionString);
        }
    }
}