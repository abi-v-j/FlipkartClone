using System;

namespace FlipkartClone.Models
{
    public class Brand
    {
        public int Id { get; set; }

        public string BrandName { get; set; }

        public string BrandLogoUrl { get; set; }

        public bool IsActive { get; set; }

        public bool IsDeleted { get; set; }

        public DateTime CreatedAt { get; set; }

        public DateTime? UpdatedAt { get; set; }
    }
}