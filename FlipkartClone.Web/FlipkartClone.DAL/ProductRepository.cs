using System;
using System.Data;
using System.Data.SqlClient;
using FlipkartClone.Models;

namespace FlipkartClone.DAL
{
    public class ProductRepository
    {
        public void Insert(Product product)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Product_Insert", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@ProductName", product.ProductName);
                    command.Parameters.AddWithValue("@ProductCode", product.ProductCode);
                    command.Parameters.AddWithValue("@ShortDescription", string.IsNullOrWhiteSpace(product.ShortDescription) ? (object)DBNull.Value : product.ShortDescription);
                    command.Parameters.AddWithValue("@Description", string.IsNullOrWhiteSpace(product.Description) ? (object)DBNull.Value : product.Description);
                    command.Parameters.AddWithValue("@CategoryId", product.CategoryId);
                    command.Parameters.AddWithValue("@BrandId", product.BrandId.HasValue ? (object)product.BrandId.Value : DBNull.Value);
                    command.Parameters.AddWithValue("@Price", product.Price);
                    command.Parameters.AddWithValue("@OfferPrice", product.OfferPrice.HasValue ? (object)product.OfferPrice.Value : DBNull.Value);
                    command.Parameters.AddWithValue("@StockQuantity", product.StockQuantity);
                    command.Parameters.AddWithValue("@MainImageUrl", string.IsNullOrWhiteSpace(product.MainImageUrl) ? (object)DBNull.Value : product.MainImageUrl);
                    command.Parameters.AddWithValue("@IsFeatured", product.IsFeatured);
                    command.Parameters.AddWithValue("@IsActive", product.IsActive);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        public void Update(Product product)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Product_Update", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@Id", product.Id);
                    command.Parameters.AddWithValue("@ProductName", product.ProductName);
                    command.Parameters.AddWithValue("@ProductCode", product.ProductCode);
                    command.Parameters.AddWithValue("@ShortDescription", string.IsNullOrWhiteSpace(product.ShortDescription) ? (object)DBNull.Value : product.ShortDescription);
                    command.Parameters.AddWithValue("@Description", string.IsNullOrWhiteSpace(product.Description) ? (object)DBNull.Value : product.Description);
                    command.Parameters.AddWithValue("@CategoryId", product.CategoryId);
                    command.Parameters.AddWithValue("@BrandId", product.BrandId.HasValue ? (object)product.BrandId.Value : DBNull.Value);
                    command.Parameters.AddWithValue("@Price", product.Price);
                    command.Parameters.AddWithValue("@OfferPrice", product.OfferPrice.HasValue ? (object)product.OfferPrice.Value : DBNull.Value);
                    command.Parameters.AddWithValue("@StockQuantity", product.StockQuantity);
                    command.Parameters.AddWithValue("@MainImageUrl", string.IsNullOrWhiteSpace(product.MainImageUrl) ? (object)DBNull.Value : product.MainImageUrl);
                    command.Parameters.AddWithValue("@IsFeatured", product.IsFeatured);
                    command.Parameters.AddWithValue("@IsActive", product.IsActive);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        public void Delete(int id)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Product_Delete", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.AddWithValue("@Id", id);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        public DataTable GetAll()
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Product_GetAll", connection))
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

        public Product GetById(int id)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Product_GetById", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.AddWithValue("@Id", id);

                    connection.Open();

                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new Product
                            {
                                Id = Convert.ToInt32(reader["Id"]),
                                ProductName = reader["ProductName"].ToString(),
                                ProductCode = reader["ProductCode"].ToString(),
                                ShortDescription = reader["ShortDescription"] == DBNull.Value ? null : reader["ShortDescription"].ToString(),
                                Description = reader["Description"] == DBNull.Value ? null : reader["Description"].ToString(),
                                CategoryId = Convert.ToInt32(reader["CategoryId"]),

                                BrandId = reader["BrandId"] == DBNull.Value
                                    ? (int?)null
                                    : Convert.ToInt32(reader["BrandId"]),

                                Price = Convert.ToDecimal(reader["Price"]),

                                OfferPrice = reader["OfferPrice"] == DBNull.Value
                                    ? (decimal?)null
                                    : Convert.ToDecimal(reader["OfferPrice"]),

                                StockQuantity = Convert.ToInt32(reader["StockQuantity"]),
                                MainImageUrl = reader["MainImageUrl"] == DBNull.Value ? null : reader["MainImageUrl"].ToString(),
                                IsFeatured = Convert.ToBoolean(reader["IsFeatured"]),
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