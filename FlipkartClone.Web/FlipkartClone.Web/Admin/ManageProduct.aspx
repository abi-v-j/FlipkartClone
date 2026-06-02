<%@ Page Title="Manage Product" Language="C#" MasterPageFile="~/Shared/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageProduct.aspx.cs" Inherits="FlipkartClone.Web.Admin.ManageProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    Manage Product
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeader" runat="server">
    Manage Product
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <asp:HiddenField ID="hdnProductId" runat="server" />
    <asp:HiddenField ID="hdnMainImageUrl" runat="server" />

    <h2>Product</h2>

    <asp:Label ID="lblProductName" runat="server" Text="Product Name"></asp:Label>
    <br />
    <asp:TextBox ID="txtProductName" runat="server"></asp:TextBox>
    <br />
    <br />

    <asp:Label ID="lblProductCode" runat="server" Text="Product Code"></asp:Label>
    <br />
    <asp:TextBox ID="txtProductCode" runat="server"></asp:TextBox>
    <br />
    <br />

    <asp:Label ID="lblCategory" runat="server" Text="Category"></asp:Label>
    <br />

    <asp:DropDownList
        ID="ddlCategory"
        runat="server"
        AutoPostBack="true"
        OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
    </asp:DropDownList>

    <br />
    <br />

    <asp:Panel ID="pnlChildCategory" runat="server" Visible="false">

        <asp:Label ID="lblChildCategory" runat="server" Text="Sub Category"></asp:Label>
        <br />

        <asp:DropDownList ID="ddlChildCategory" runat="server"></asp:DropDownList>

        <br />
        <br />

    </asp:Panel>

    <asp:Label ID="lblBrand" runat="server" Text="Brand"></asp:Label>
    <br />
    <asp:DropDownList ID="ddlBrand" runat="server"></asp:DropDownList>
    <br />
    <br />

    <asp:Label ID="lblShortDescription" runat="server" Text="Short Description"></asp:Label>
    <br />
    <asp:TextBox ID="txtShortDescription" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
    <br />
    <br />

    <asp:Label ID="lblDescription" runat="server" Text="Product Details"></asp:Label>
    <br />
    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="5"></asp:TextBox>
    <br />
    <br />

    <asp:Label ID="lblPrice" runat="server" Text="Price"></asp:Label>
    <br />
    <asp:TextBox ID="txtPrice" runat="server"></asp:TextBox>
    <br />
    <br />

    <asp:Label ID="lblOfferPrice" runat="server" Text="Offer Price"></asp:Label>
    <br />
    <asp:TextBox ID="txtOfferPrice" runat="server"></asp:TextBox>
    <br />
    <br />

    <asp:Label ID="lblStockQuantity" runat="server" Text="Stock Quantity"></asp:Label>
    <br />
    <asp:TextBox ID="txtStockQuantity" runat="server"></asp:TextBox>
    <br />
    <br />

    <asp:Label ID="lblProductImage" runat="server" Text="Main Product Image"></asp:Label>
    <br />
    <asp:FileUpload ID="fuMainImage" runat="server" />
    <br />
    <br />

    <asp:Image ID="imgProductPreview" runat="server" Width="100" Height="80" Visible="false" />
    <br />
    <br />

    <asp:CheckBox ID="chkIsFeatured" runat="server" Text="Featured Product" />
    <br />
    <br />

    <asp:CheckBox ID="chkIsActive" runat="server" Text="Active" Checked="true" />
    <br />
    <br />

    <asp:Button
        ID="btnSave"
        runat="server"
        Text="Save Product"
        OnClick="btnSave_Click" />

    &nbsp;

    <asp:Button
        ID="btnCancel"
        runat="server"
        Text="Cancel"
        OnClick="btnCancel_Click" />

    <br />
    <br />

    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <br />
    <br />

    <h3>Product List</h3>

    <asp:GridView
        ID="gvProducts"
        runat="server"
        AutoGenerateColumns="false"
        OnRowCommand="gvProducts_RowCommand">

        <Columns>
            <asp:BoundField DataField="Id" HeaderText="Id" />
            <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
            <asp:BoundField DataField="ProductCode" HeaderText="Code" />
            <asp:BoundField DataField="CategoryName" HeaderText="Category" />
            <asp:BoundField DataField="BrandName" HeaderText="Brand" />
            <asp:BoundField DataField="Price" HeaderText="Price" />
            <asp:BoundField DataField="OfferPrice" HeaderText="Offer Price" />
            <asp:BoundField DataField="StockQuantity" HeaderText="Stock" />

            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <asp:Image
                        ID="imgProduct"
                        runat="server"
                        ImageUrl='<%# GetProductImageUrl(Eval("MainImageUrl")) %>'
                        Width="60"
                        Height="50" />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:CheckBoxField DataField="IsFeatured" HeaderText="Featured" />
            <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />

            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>

                    <asp:LinkButton
                        ID="btnEdit"
                        runat="server"
                        Text="Edit"
                        CommandName="EditProduct"
                        CommandArgument='<%# Eval("Id") %>'>
                    </asp:LinkButton>

                    &nbsp; | &nbsp;

                    <asp:LinkButton
                        ID="btnDelete"
                        runat="server"
                        Text="Delete"
                        CommandName="DeleteProduct"
                        CommandArgument='<%# Eval("Id") %>'
                        OnClientClick="return confirm('Are you sure you want to delete this product?');">
                    </asp:LinkButton>

                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>

</asp:Content>
