using System;
using System.Data;
using FlipkartClone.DAL;
using FlipkartClone.Models;

namespace FlipkartClone.BLL
{
    public class BrandService
    {
        private readonly BrandRepository _brandRepository;

        public BrandService()
        {
            _brandRepository = new BrandRepository();
        }

        public void Save(Brand brand)
        {
            if (brand == null)
            {
                throw new Exception("Brand data is required.");
            }

            if (string.IsNullOrWhiteSpace(brand.BrandName))
            {
                throw new Exception("Brand name is required.");
            }

            brand.BrandName = brand.BrandName.Trim();

            if (brand.Id == 0)
            {
                _brandRepository.Insert(brand);
            }
            else
            {
                _brandRepository.Update(brand);
            }
        }

        public DataTable GetAll()
        {
            return _brandRepository.GetAll();
        }

        public Brand GetById(int id)
        {
            if (id <= 0)
            {
                throw new Exception("Invalid brand id.");
            }

            return _brandRepository.GetById(id);
        }

        public void Delete(int id)
        {
            if (id <= 0)
            {
                throw new Exception("Invalid brand id.");
            }

            _brandRepository.Delete(id);
        }
    }
}