using System;
using System.Data;
using System.Data.SqlClient;
using FlipkartClone.Models;
namespace FlipkartClone.DAL
{
    public class BrandRepository
    {
        public void Insert(Brand brand)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Brand_Insert", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@BrandName", brand.BrandName);
                    command.Parameters.AddWithValue("@BrandLogoUrl", string.IsNullOrWhiteSpace(brand.BrandLogoUrl)
                        ? (object)DBNull.Value
                        : brand.BrandLogoUrl);
                    command.Parameters.AddWithValue("@IsActive", brand.IsActive);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        public DataTable GetAll()
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Brand_GetAll", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable table = new DataTable();
                        adapter.Fill(table);
                        return table;
                    }
                }
            }
        }

        public void Delete(int id)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Brand_Delete", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@Id", id);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }
        public void Update(Brand brand)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Brand_Update", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@Id", brand.Id);
                    command.Parameters.AddWithValue("@BrandName", brand.BrandName);
                    command.Parameters.AddWithValue("@BrandLogoUrl", string.IsNullOrWhiteSpace(brand.BrandLogoUrl)
                        ? (object)DBNull.Value
                        : brand.BrandLogoUrl);
                    command.Parameters.AddWithValue("@IsActive", brand.IsActive);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        public Brand GetById(int id)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Brand_GetById", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.AddWithValue("@Id", id);

                    connection.Open();

                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new Brand
                            {
                                Id = Convert.ToInt32(reader["Id"]),
                                BrandName = reader["BrandName"].ToString(),
                                BrandLogoUrl = reader["BrandLogoUrl"] == DBNull.Value
                                    ? null
                                    : reader["BrandLogoUrl"].ToString(),
                                IsActive = Convert.ToBoolean(reader["IsActive"]),
                                IsDeleted = Convert.ToBoolean(reader["IsDeleted"]),
                                CreatedAt = Convert.ToDateTime(reader["CreatedAt"]),
                                UpdatedAt = reader["UpdatedAt"] == DBNull.Value
                                    ? (DateTime?)null
                                    : Convert.ToDateTime(reader["UpdatedAt"])
                            };
                        }
                    }
                }
            }

            return null;
        }
    }
}