using System;
using System.Data;
using FlipkartClone.DAL;
using FlipkartClone.Models;

namespace FlipkartClone.BLL
{
    public class CategoryService
    {
        private readonly CategoryRepository _categoryRepository;

        public CategoryService()
        {
            _categoryRepository = new CategoryRepository();
        }

        public void Save(Category category)
        {
            if (category == null)
            {
                throw new Exception("Category data is required.");
            }

            if (string.IsNullOrWhiteSpace(category.CategoryName))
            {
                throw new Exception("Category name is required.");
            }

            category.CategoryName = category.CategoryName.Trim();

            if (category.ParentCategoryId.HasValue && category.ParentCategoryId.Value == category.Id)
            {
                throw new Exception("Category cannot be its own parent.");
            }

            if (category.DisplayOrder < 0)
            {
                throw new Exception("Display order cannot be negative.");
            }

            if (category.Id == 0)
            {
                _categoryRepository.Insert(category);
            }
            else
            {
                _categoryRepository.Update(category);
            }
        }

        public void Delete(int id)
        {
            if (id <= 0)
            {
                throw new Exception("Invalid category id.");
            }

            _categoryRepository.Delete(id);
        }

        public DataTable GetAll()
        {
            return _categoryRepository.GetAll();
        }

        public Category GetById(int id)
        {
            if (id <= 0)
            {
                throw new Exception("Invalid category id.");
            }

            return _categoryRepository.GetById(id);
        }

        public DataTable GetParentList(int? excludeCategoryId = null)
        {
            return _categoryRepository.GetParentList(excludeCategoryId);
        }

        public DataTable GetChildrenByParentId(int parentCategoryId)
        {
            if (parentCategoryId <= 0)
            {
                throw new Exception("Invalid parent category id.");
            }

            return _categoryRepository.GetChildrenByParentId(parentCategoryId);
        }
    }
}