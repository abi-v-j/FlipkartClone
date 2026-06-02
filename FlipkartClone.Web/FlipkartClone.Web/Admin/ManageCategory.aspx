<%@ Page Title="Manage Category" Language="C#" MasterPageFile="~/Shared/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageCategory.aspx.cs" Inherits="FlipkartClone.Web.Admin.ManageCategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    Manage Category
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeader" runat="server">
    Manage Category
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <asp:HiddenField ID="hdnCategoryId" runat="server" />
    <asp:HiddenField ID="hdnCategoryImageUrl" runat="server" />

    <h2>Category</h2>

    <asp:Label ID="lblCategoryName" runat="server" Text="Category Name"></asp:Label>
    <br />
    <asp:TextBox ID="txtCategoryName" runat="server"></asp:TextBox>
    <br /><br />

    <asp:Label ID="lblParentCategory" runat="server" Text="Parent Category"></asp:Label>
    <br />
    <asp:DropDownList ID="ddlParentCategory" runat="server"></asp:DropDownList>
    <br /><br />

    <asp:Label ID="lblCategoryImage" runat="server" Text="Category Image"></asp:Label>
    <br />
    <asp:FileUpload ID="fuCategoryImage" runat="server" />
    <br /><br />

    <asp:Image ID="imgCategoryPreview" runat="server" Width="100" Height="70" Visible="false" />
    <br /><br />

    <asp:Label ID="lblDisplayOrder" runat="server" Text="Display Order"></asp:Label>
    <br />
    <asp:TextBox ID="txtDisplayOrder" runat="server" Text="0"></asp:TextBox>
    <br /><br />

    <asp:CheckBox ID="chkIsActive" runat="server" Text="Active" Checked="true" />
    <br /><br />

    <asp:Button 
        ID="btnSave" 
        runat="server" 
        Text="Save Category" 
        OnClick="btnSave_Click" />

    &nbsp;

    <asp:Button 
        ID="btnCancel" 
        runat="server" 
        Text="Cancel" 
        OnClick="btnCancel_Click" />

    <br /><br />

    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <br /><br />

    <h3>Category List</h3>

    <asp:GridView 
        ID="gvCategories" 
        runat="server" 
        AutoGenerateColumns="false"
        OnRowCommand="gvCategories_RowCommand">

        <Columns>
            <asp:BoundField DataField="Id" HeaderText="Id" />
            <asp:BoundField DataField="CategoryName" HeaderText="Category Name" />
            <asp:BoundField DataField="ParentCategoryName" HeaderText="Parent Category" />

            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <asp:Image 
                        ID="imgCategory" 
                        runat="server" 
                        ImageUrl='<%# GetCategoryImageUrl(Eval("CategoryImageUrl")) %>' 
                        Width="60" 
                        Height="40" />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="DisplayOrder" HeaderText="Display Order" />
            <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />
            <asp:BoundField DataField="CreatedAt" HeaderText="Created At" />
            <asp:BoundField DataField="UpdatedAt" HeaderText="Updated At" />

            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>

                    <asp:LinkButton 
                        ID="btnEdit" 
                        runat="server"
                        Text="Edit"
                        CommandName="EditCategory"
                        CommandArgument='<%# Eval("Id") %>'>
                    </asp:LinkButton>

                    &nbsp; | &nbsp;

                    <asp:LinkButton 
                        ID="btnDelete" 
                        runat="server"
                        Text="Delete"
                        CommandName="DeleteCategory"
                        CommandArgument='<%# Eval("Id") %>'
                        OnClientClick="return confirm('Are you sure you want to delete this category?');">
                    </asp:LinkButton>

                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>

</asp:Content>