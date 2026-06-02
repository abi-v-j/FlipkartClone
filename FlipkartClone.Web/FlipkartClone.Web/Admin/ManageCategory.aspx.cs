using System;
using System.Web.UI.WebControls;
using FlipkartClone.BLL;
using FlipkartClone.Common;
using FlipkartClone.Models;

namespace FlipkartClone.Web.Admin
{
    public partial class ManageCategory : System.Web.UI.Page
    {
        private readonly CategoryService _categoryService;

        public ManageCategory()
        {
            _categoryService = new CategoryService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadParentCategories();
                LoadCategories();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                int displayOrder;

                if (!int.TryParse(txtDisplayOrder.Text.Trim(), out displayOrder))
                {
                    lblMessage.Text = "Enter valid display order.";
                    return;
                }

                string imageUrl = hdnCategoryImageUrl.Value;

                if (fuCategoryImage.HasFile)
                {
                    string physicalPath = Server.MapPath("~/Uploads/Categories/");
                    string virtualPath = "~/Uploads/Categories";

                    imageUrl = FileUploadHelper.SaveImage(fuCategoryImage, physicalPath, virtualPath);
                }

                Category category = new Category
                {
                    Id = string.IsNullOrWhiteSpace(hdnCategoryId.Value)
                        ? 0
                        : Convert.ToInt32(hdnCategoryId.Value),

                    CategoryName = txtCategoryName.Text.Trim(),

                    ParentCategoryId = string.IsNullOrWhiteSpace(ddlParentCategory.SelectedValue)
                        ? (int?)null
                        : Convert.ToInt32(ddlParentCategory.SelectedValue),

                    CategoryImageUrl = string.IsNullOrWhiteSpace(imageUrl) ? null : imageUrl,

                    DisplayOrder = displayOrder,

                    IsActive = chkIsActive.Checked,

                    IsDeleted = false
                };

                _categoryService.Save(category);

                lblMessage.Text = category.Id == 0
                    ? "Category saved successfully."
                    : "Category updated successfully.";

                ResetForm();
                LoadParentCategories();
                LoadCategories();
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
        }

        private void LoadCategories()
        {
            gvCategories.DataSource = _categoryService.GetAll();
            gvCategories.DataBind();
        }

        private void LoadParentCategories(int? excludeCategoryId = null)
        {
            ddlParentCategory.DataSource = _categoryService.GetParentList(excludeCategoryId);
            ddlParentCategory.DataTextField = "CategoryName";
            ddlParentCategory.DataValueField = "Id";
            ddlParentCategory.DataBind();

            ddlParentCategory.Items.Insert(0, new ListItem("-- No Parent Category --", ""));
        }

        protected void gvCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int categoryId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditCategory")
            {
                LoadCategoryForEdit(categoryId);
            }

            if (e.CommandName == "DeleteCategory")
            {
                _categoryService.Delete(categoryId);

                lblMessage.Text = "Category deleted successfully.";

                ResetForm();
                LoadParentCategories();
                LoadCategories();
            }
        }

        private void LoadCategoryForEdit(int categoryId)
        {
            Category category = _categoryService.GetById(categoryId);

            if (category == null)
            {
                lblMessage.Text = "Category not found.";
                return;
            }

            LoadParentCategories(category.Id);

            hdnCategoryId.Value = category.Id.ToString();
            hdnCategoryImageUrl.Value = category.CategoryImageUrl;

            txtCategoryName.Text = category.CategoryName;

            ddlParentCategory.SelectedValue = category.ParentCategoryId.HasValue
                ? category.ParentCategoryId.Value.ToString()
                : "";

            txtDisplayOrder.Text = category.DisplayOrder.ToString();

            chkIsActive.Checked = category.IsActive;

            if (!string.IsNullOrWhiteSpace(category.CategoryImageUrl))
            {
                imgCategoryPreview.ImageUrl = ResolveUrl(category.CategoryImageUrl);
                imgCategoryPreview.Visible = true;
            }
            else
            {
                imgCategoryPreview.ImageUrl = "";
                imgCategoryPreview.Visible = false;
            }

            btnSave.Text = "Update Category";
            lblMessage.Text = "Edit mode enabled.";
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ResetForm();
            LoadParentCategories();
        }

        private void ResetForm()
        {
            hdnCategoryId.Value = "";
            hdnCategoryImageUrl.Value = "";

            txtCategoryName.Text = "";
            txtDisplayOrder.Text = "0";

            ddlParentCategory.SelectedIndex = 0;

            chkIsActive.Checked = true;

            imgCategoryPreview.ImageUrl = "";
            imgCategoryPreview.Visible = false;

            btnSave.Text = "Save Category";
        }

        protected string GetCategoryImageUrl(object imageUrl)
        {
            if (imageUrl == null || imageUrl == DBNull.Value || string.IsNullOrWhiteSpace(imageUrl.ToString()))
            {
                return ResolveUrl("~/Content/images/no-image.png");
            }

            return ResolveUrl(imageUrl.ToString());
        }
    }
}