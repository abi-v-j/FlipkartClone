using System;
using System.IO;
using System.Web.UI.WebControls;

namespace FlipkartClone.Common
{
    public static class FileUploadHelper
    {
        public static string SaveImage(
            FileUpload fileUpload,
            string physicalFolderPath,
            string virtualFolderPath)
        {
            if (fileUpload == null || !fileUpload.HasFile)
            {
                return null;
            }

            string extension = Path.GetExtension(fileUpload.FileName).ToLower();

            string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp" };

            if (Array.IndexOf(allowedExtensions, extension) < 0)
            {
                throw new Exception("Only JPG, JPEG, PNG and WEBP files are allowed.");
            }

            int maxFileSize = 2 * 1024 * 1024; // 2 MB

            if (fileUpload.PostedFile.ContentLength > maxFileSize)
            {
                throw new Exception("Image size must be less than 2 MB.");
            }

            if (!Directory.Exists(physicalFolderPath))
            {
                Directory.CreateDirectory(physicalFolderPath);
            }

            string fileName = Guid.NewGuid().ToString("N") + extension;

            string fullFilePath = Path.Combine(physicalFolderPath, fileName);

            fileUpload.SaveAs(fullFilePath);

            return virtualFolderPath.TrimEnd('/') + "/" + fileName;
        }
    }
}