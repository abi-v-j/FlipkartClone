using System;
using System.Web.UI.WebControls;
using FlipkartClone.BLL;
using FlipkartClone.Common;
using FlipkartClone.Models;

namespace FlipkartClone.Web.Admin
{
    public partial class ManageBrand : System.Web.UI.Page
    {
        private readonly BrandService _brandService;

        public ManageBrand()
        {
            _brandService = new BrandService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBrands();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string brandName = txtBrandName.Text.Trim();

                if (string.IsNullOrWhiteSpace(brandName))
                {
                    lblMessage.Text = "Brand name is required.";
                    return;
                }

                string logoUrl = hdnBrandLogoUrl.Value;

                if (fuBrandLogo.HasFile)
                {
                    string physicalPath = Server.MapPath("~/Uploads/Brands/");
                    string virtualPath = "~/Uploads/Brands";

                    logoUrl = FileUploadHelper.SaveImage(fuBrandLogo, physicalPath, virtualPath);
                }

                Brand brand = new Brand
                {
                    Id = string.IsNullOrWhiteSpace(hdnBrandId.Value)
                        ? 0
                        : Convert.ToInt32(hdnBrandId.Value),

                    BrandName = brandName,
                    BrandLogoUrl = string.IsNullOrWhiteSpace(logoUrl) ? null : logoUrl,
                    IsActive = chkIsActive.Checked,
                };

                _brandService.Save(brand);

                if (brand.Id == 0)
                {
                    lblMessage.Text = "Brand saved successfully.";
                }
                else
                {
                    lblMessage.Text = "Brand updated successfully.";
                }

                ResetForm();
                LoadBrands();
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
        }

        private void LoadBrands()
        {
            gvBrands.DataSource = _brandService.GetAll();
            gvBrands.DataBind();
        }

        protected void gvBrands_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int brandId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditBrand")
            {
                LoadBrandForEdit(brandId);
            }

            if (e.CommandName == "DeleteBrand")
            {
                _brandService.Delete(brandId);

                lblMessage.Text = "Brand deleted successfully.";

                ResetForm();
                LoadBrands();
            }
        }

        private void LoadBrandForEdit(int brandId)
        {
            Brand brand = _brandService.GetById(brandId);

            if (brand == null)
            {
                lblMessage.Text = "Brand not found.";
                return;
            }

            hdnBrandId.Value = brand.Id.ToString();
            hdnBrandLogoUrl.Value = brand.BrandLogoUrl;

            txtBrandName.Text = brand.BrandName;
            chkIsActive.Checked = brand.IsActive;

            if (!string.IsNullOrWhiteSpace(brand.BrandLogoUrl))
            {
                imgBrandLogoPreview.ImageUrl = ResolveUrl(brand.BrandLogoUrl);
                imgBrandLogoPreview.Visible = true;
            }
            else
            {
                imgBrandLogoPreview.Visible = false;
            }

            btnSave.Text = "Update Brand";
            lblMessage.Text = "Edit mode enabled.";
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ResetForm();
        }

        private void ResetForm()
        {
            hdnBrandId.Value = "";
            hdnBrandLogoUrl.Value = "";

            txtBrandName.Text = "";
            chkIsActive.Checked = true;

            imgBrandLogoPreview.ImageUrl = "";
            imgBrandLogoPreview.Visible = false;

            btnSave.Text = "Save Brand";
        }

        protected string GetBrandLogoUrl(object logoUrl)
        {
            if (logoUrl == null || logoUrl == DBNull.Value || string.IsNullOrWhiteSpace(logoUrl.ToString()))
            {
                return ResolveUrl("~/Content/images/no-image.png");
            }

            return ResolveUrl(logoUrl.ToString());
        }
    }
}