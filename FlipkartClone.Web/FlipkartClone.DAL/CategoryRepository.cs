using System;
using System.Data;
using System.Data.SqlClient;
using FlipkartClone.Models;

namespace FlipkartClone.DAL
{
    public class CategoryRepository
    {
        public void Insert(Category category)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Category_Insert", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@CategoryName", category.CategoryName);

                    command.Parameters.AddWithValue("@ParentCategoryId", category.ParentCategoryId.HasValue
                        ? (object)category.ParentCategoryId.Value
                        : DBNull.Value);

                    command.Parameters.AddWithValue("@CategoryImageUrl", string.IsNullOrWhiteSpace(category.CategoryImageUrl)
                        ? (object)DBNull.Value
                        : category.CategoryImageUrl);

                    command.Parameters.AddWithValue("@DisplayOrder", category.DisplayOrder);

                    command.Parameters.AddWithValue("@IsActive", category.IsActive);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        public void Update(Category category)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Category_Update", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@Id", category.Id);
                    command.Parameters.AddWithValue("@CategoryName", category.CategoryName);

                    command.Parameters.AddWithValue("@ParentCategoryId", category.ParentCategoryId.HasValue
                        ? (object)category.ParentCategoryId.Value
                        : DBNull.Value);

                    command.Parameters.AddWithValue("@CategoryImageUrl", string.IsNullOrWhiteSpace(category.CategoryImageUrl)
                        ? (object)DBNull.Value
                        : category.CategoryImageUrl);

                    command.Parameters.AddWithValue("@DisplayOrder", category.DisplayOrder);

                    command.Parameters.AddWithValue("@IsActive", category.IsActive);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        public void Delete(int id)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Category_Delete", connection))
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
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Category_GetAll", connection))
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

        public Category GetById(int id)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Category_GetById", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@Id", id);

                    connection.Open();

                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new Category
                            {
                                Id = Convert.ToInt32(reader["Id"]),

                                CategoryName = reader["CategoryName"].ToString(),

                                ParentCategoryId = reader["ParentCategoryId"] == DBNull.Value
                                    ? (int?)null
                                    : Convert.ToInt32(reader["ParentCategoryId"]),

                                CategoryImageUrl = reader["CategoryImageUrl"] == DBNull.Value
                                    ? null
                                    : reader["CategoryImageUrl"].ToString(),

                                DisplayOrder = Convert.ToInt32(reader["DisplayOrder"]),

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

        public DataTable GetParentList(int? excludeCategoryId = null)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Category_GetParentList", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;

                    command.Parameters.AddWithValue("@ExcludeCategoryId", excludeCategoryId.HasValue
                        ? (object)excludeCategoryId.Value
                        : DBNull.Value);

                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable table = new DataTable();
                        adapter.Fill(table);
                        return table;
                    }
                }
            }
        }
        public DataTable GetChildrenByParentId(int parentCategoryId)
        {
            using (SqlConnection connection = DbConnectionFactory.CreateConnection())
            {
                using (SqlCommand command = new SqlCommand("dbo.usp_PIM_Category_GetChildrenByParentId", connection))
                {
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.AddWithValue("@ParentCategoryId", parentCategoryId);

                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable table = new DataTable();
                        adapter.Fill(table);
                        return table;
                    }
                }
            }
        }
    }
}