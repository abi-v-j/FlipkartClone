using System;

namespace FlipkartClone.Models
{
    public class Product
    {
        public int Id { get; set; }

        public string ProductName { get; set; }

        public string ProductCode { get; set; }

        public string ShortDescription { get; set; }

        public string Description { get; set; }

        public int CategoryId { get; set; }

        public int? BrandId { get; set; }

        public decimal Price { get; set; }

        public decimal? OfferPrice { get; set; }

        public int StockQuantity { get; set; }

        public string MainImageUrl { get; set; }

        public bool IsFeatured { get; set; }

        public bool IsActive { get; set; }

        public bool IsDeleted { get; set; }

        public DateTime CreatedAt { get; set; }

        public DateTime? UpdatedAt { get; set; }
    }
}