using System;
using System.Data;
using FlipkartClone.DAL;
using FlipkartClone.Models;

namespace FlipkartClone.BLL
{
    public class ProductService
    {
        private readonly ProductRepository _productRepository;

        public ProductService()
        {
            _productRepository = new ProductRepository();
        }

        public void Save(Product product)
        {
            if (product == null)
            {
                throw new Exception("Product data is required.");
            }

            if (string.IsNullOrWhiteSpace(product.ProductName))
            {
                throw new Exception("Product name is required.");
            }

            if (string.IsNullOrWhiteSpace(product.ProductCode))
            {
                throw new Exception("Product code is required.");
            }

            if (product.CategoryId <= 0)
            {
                throw new Exception("Category is required.");
            }

            if (product.Price <= 0)
            {
                throw new Exception("Price must be greater than zero.");
            }

            if (product.OfferPrice.HasValue && product.OfferPrice.Value < 0)
            {
                throw new Exception("Offer price cannot be negative.");
            }

            if (product.OfferPrice.HasValue && product.OfferPrice.Value > product.Price)
            {
                throw new Exception("Offer price cannot be greater than price.");
            }

            if (product.StockQuantity < 0)
            {
                throw new Exception("Stock quantity cannot be negative.");
            }

            product.ProductName = product.ProductName.Trim();
            product.ProductCode = product.ProductCode.Trim();

            if (product.Id == 0)
            {
                product.IsDeleted = false;
                _productRepository.Insert(product);
            }
            else
            {
                _productRepository.Update(product);
            }
        }

        public DataTable GetAll()
        {
            return _productRepository.GetAll();
        }

        public Product GetById(int id)
        {
            if (id <= 0)
            {
                throw new Exception("Invalid product id.");
            }

            return _productRepository.GetById(id);
        }

        public void Delete(int id)
        {
            if (id <= 0)
            {
                throw new Exception("Invalid product id.");
            }

            _productRepository.Delete(id);
        }
    }
}