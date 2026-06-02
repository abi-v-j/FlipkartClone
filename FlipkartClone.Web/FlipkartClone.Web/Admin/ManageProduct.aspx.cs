using System;
using System.Web.UI.WebControls;
using FlipkartClone.BLL;
using FlipkartClone.Common;
using FlipkartClone.Models;
using System.Data;

namespace FlipkartClone.Web.Admin
{
    public partial class ManageProduct : System.Web.UI.Page
    {
        private readonly ProductService _productService;
        private readonly CategoryService _categoryService;
        private readonly BrandService _brandService;

        public ManageProduct()
        {
            _productService = new ProductService();
            _categoryService = new CategoryService();
            _brandService = new BrandService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadBrands();
                LoadProducts();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string productName = txtProductName.Text.Trim();
                string productCode = txtProductCode.Text.Trim();

                if (string.IsNullOrWhiteSpace(productName))
                {
                    lblMessage.Text = "Product name is required.";
                    return;
                }

                if (string.IsNullOrWhiteSpace(productCode))
                {
                    lblMessage.Text = "Product code is required.";
                    return;
                }

                int finalCategoryId;

                if (string.IsNullOrWhiteSpace(ddlCategory.SelectedValue))
                {
                    lblMessage.Text = "Please select category.";
                    return;
                }

                if (pnlChildCategory.Visible)
                {
                    if (string.IsNullOrWhiteSpace(ddlChildCategory.SelectedValue))
                    {
                        lblMessage.Text = "Please select sub category.";
                        return;
                    }

                    finalCategoryId = Convert.ToInt32(ddlChildCategory.SelectedValue);
                }
                else
                {
                    finalCategoryId = Convert.ToInt32(ddlCategory.SelectedValue);
                }

               
                decimal price;
                if (!decimal.TryParse(txtPrice.Text.Trim(), out price))
                {
                    lblMessage.Text = "Enter valid price.";
                    return;
                }

                decimal? offerPrice = null;

                if (!string.IsNullOrWhiteSpace(txtOfferPrice.Text))
                {
                    decimal parsedOfferPrice;

                    if (!decimal.TryParse(txtOfferPrice.Text.Trim(), out parsedOfferPrice))
                    {
                        lblMessage.Text = "Enter valid offer price.";
                        return;
                    }

                    offerPrice = parsedOfferPrice;
                }

                int stockQuantity;

                if (!int.TryParse(txtStockQuantity.Text.Trim(), out stockQuantity))
                {
                    lblMessage.Text = "Enter valid stock quantity.";
                    return;
                }

                string imageUrl = hdnMainImageUrl.Value;

                if (fuMainImage.HasFile)
                {
                    string physicalPath = Server.MapPath("~/Uploads/Products/");
                    string virtualPath = "~/Uploads/Products";

                    imageUrl = FileUploadHelper.SaveImage(fuMainImage, physicalPath, virtualPath);
                }

                Product product = new Product
                {
                    Id = string.IsNullOrWhiteSpace(hdnProductId.Value)
                        ? 0
                        : Convert.ToInt32(hdnProductId.Value),

                    ProductName = productName,
                    ProductCode = productCode,
                    ShortDescription = txtShortDescription.Text.Trim(),
                    Description = txtDescription.Text.Trim(),
                    CategoryId = finalCategoryId,
                    BrandId = string.IsNullOrWhiteSpace(ddlBrand.SelectedValue)
                        ? (int?)null
                        : Convert.ToInt32(ddlBrand.SelectedValue),

                    Price = price,
                    OfferPrice = offerPrice,
                    StockQuantity = stockQuantity,
                    MainImageUrl = string.IsNullOrWhiteSpace(imageUrl) ? null : imageUrl,
                    IsFeatured = chkIsFeatured.Checked,
                    IsActive = chkIsActive.Checked,
                    IsDeleted = false
                };

                _productService.Save(product);

                lblMessage.Text = product.Id == 0
                    ? "Product saved successfully."
                    : "Product updated successfully.";

                ResetForm();
                LoadProducts();
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
        }

        private void LoadCategories()
        {
            ddlCategory.DataSource = _categoryService.GetParentList();
            ddlCategory.DataTextField = "CategoryName";
            ddlCategory.DataValueField = "Id";
            ddlCategory.DataBind();

            ddlCategory.Items.Insert(0, new ListItem("-- Select Category --", ""));

            pnlChildCategory.Visible = false;
            ddlChildCategory.Items.Clear();
        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            pnlChildCategory.Visible = false;
            ddlChildCategory.Items.Clear();

            if (string.IsNullOrWhiteSpace(ddlCategory.SelectedValue))
            {
                return;
            }

            int parentCategoryId = Convert.ToInt32(ddlCategory.SelectedValue);

            BindChildCategories(parentCategoryId);
        }

        private void LoadBrands()
        {
            ddlBrand.DataSource = _brandService.GetAll();
            ddlBrand.DataTextField = "BrandName";
            ddlBrand.DataValueField = "Id";
            ddlBrand.DataBind();

            ddlBrand.Items.Insert(0, new ListItem("-- Select Brand --", ""));
        }

        private void LoadProducts()
        {
            gvProducts.DataSource = _productService.GetAll();
            gvProducts.DataBind();
        }

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int productId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditProduct")
            {
                LoadProductForEdit(productId);
            }

            if (e.CommandName == "DeleteProduct")
            {
                _productService.Delete(productId);

                lblMessage.Text = "Product deleted successfully.";

                ResetForm();
                LoadProducts();
            }
        }

        private void LoadProductForEdit(int productId)
        {
            Product product = _productService.GetById(productId);

            if (product == null)
            {
                lblMessage.Text = "Product not found.";
                return;
            }

            hdnProductId.Value = product.Id.ToString();
            hdnMainImageUrl.Value = product.MainImageUrl;

            txtProductName.Text = product.ProductName;
            txtProductCode.Text = product.ProductCode;
            txtShortDescription.Text = product.ShortDescription;
            txtDescription.Text = product.Description;
            txtPrice.Text = product.Price.ToString("0.00");
            txtOfferPrice.Text = product.OfferPrice.HasValue ? product.OfferPrice.Value.ToString("0.00") : "";
            txtStockQuantity.Text = product.StockQuantity.ToString();

            Category selectedCategory = _categoryService.GetById(product.CategoryId);

            if (selectedCategory != null && selectedCategory.ParentCategoryId.HasValue)
            {
                ddlCategory.SelectedValue = selectedCategory.ParentCategoryId.Value.ToString();

                BindChildCategories(selectedCategory.ParentCategoryId.Value);

                ddlChildCategory.SelectedValue = product.CategoryId.ToString();
            }
            else
            {
                ddlCategory.SelectedValue = product.CategoryId.ToString();

                pnlChildCategory.Visible = false;
                ddlChildCategory.Items.Clear();
            }
            ddlBrand.SelectedValue = product.BrandId.HasValue
                ? product.BrandId.Value.ToString()
                : "";

            chkIsFeatured.Checked = product.IsFeatured;
            chkIsActive.Checked = product.IsActive;

            if (!string.IsNullOrWhiteSpace(product.MainImageUrl))
            {
                imgProductPreview.ImageUrl = ResolveUrl(product.MainImageUrl);
                imgProductPreview.Visible = true;
            }
            else
            {
                imgProductPreview.ImageUrl = "";
                imgProductPreview.Visible = false;
            }

            btnSave.Text = "Update Product";
            lblMessage.Text = "Edit mode enabled.";
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ResetForm();
        }

        private void ResetForm()
        {
            hdnProductId.Value = "";
            hdnMainImageUrl.Value = "";

            txtProductName.Text = "";
            txtProductCode.Text = "";
            txtShortDescription.Text = "";
            txtDescription.Text = "";
            txtPrice.Text = "";
            txtOfferPrice.Text = "";
            txtStockQuantity.Text = "";

            ddlCategory.SelectedIndex = 0;
            ddlBrand.SelectedIndex = 0;

            pnlChildCategory.Visible = false;
            ddlChildCategory.Items.Clear();

            chkIsFeatured.Checked = false;
            chkIsActive.Checked = true;

            imgProductPreview.ImageUrl = "";
            imgProductPreview.Visible = false;

            btnSave.Text = "Save Product";
        }

        protected string GetProductImageUrl(object imageUrl)
        {
            if (imageUrl == null || imageUrl == DBNull.Value || string.IsNullOrWhiteSpace(imageUrl.ToString()))
            {
                return ResolveUrl("~/Content/images/no-image.png");
            }

            return ResolveUrl(imageUrl.ToString());
        }

        private void BindChildCategories(int parentCategoryId)
        {
            DataTable childCategories = _categoryService.GetChildrenByParentId(parentCategoryId);

            ddlChildCategory.Items.Clear();
            pnlChildCategory.Visible = false;

            if (childCategories.Rows.Count > 0)
            {
                ddlChildCategory.DataSource = childCategories;
                ddlChildCategory.DataTextField = "CategoryName";
                ddlChildCategory.DataValueField = "Id";
                ddlChildCategory.DataBind();

                ddlChildCategory.Items.Insert(0, new ListItem("-- Select Sub Category --", ""));

                pnlChildCategory.Visible = true;
            }
        }
    }
}