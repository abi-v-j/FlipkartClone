<%@ Page Title="Manage Brand" Language="C#" MasterPageFile="~/Shared/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageBrand.aspx.cs" Inherits="FlipkartClone.Web.Admin.ManageBrand" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    Manage Brand
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeader" runat="server">
    Manage Brand
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <asp:HiddenField ID="hdnBrandId" runat="server" />
        <asp:HiddenField ID="hdnBrandLogoUrl" runat="server" />


    <h2>Brand</h2>

    <asp:Label ID="lblBrandName" runat="server" Text="Brand Name"></asp:Label>
    <br />

    <asp:TextBox ID="txtBrandName" runat="server"></asp:TextBox>
    <br /><br />

     <asp:Label ID="lblBrandLogo" runat="server" Text="Brand Logo"></asp:Label>
    <br />

    <asp:FileUpload ID="fuBrandLogo" runat="server" />
    <br /><br />

    <asp:Image ID="imgBrandLogoPreview" runat="server" Width="100" Height="70" Visible="false" />
    <br /><br />

    <asp:CheckBox ID="chkIsActive" runat="server" Text="Active" Checked="true" />
    <br /><br />

    <asp:Button 
        ID="btnSave" 
        runat="server" 
        Text="Save Brand" 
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

    <h3>Brand List</h3>

    <asp:GridView 
        ID="gvBrands" 
        runat="server" 
        AutoGenerateColumns="false"
        OnRowCommand="gvBrands_RowCommand">

        <Columns>
            <asp:BoundField DataField="Id" HeaderText="Id" />
            <asp:BoundField DataField="BrandName" HeaderText="Brand Name" />
             <asp:TemplateField HeaderText="Logo">
                <ItemTemplate>
                    <asp:Image 
                        ID="imgLogo" 
                        runat="server" 
                        ImageUrl='<%# GetBrandLogoUrl(Eval("BrandLogoUrl")) %>' 
                        Width="60" 
                        Height="40" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />
            <asp:BoundField DataField="CreatedAt" HeaderText="Created At" />
            <asp:BoundField DataField="UpdatedAt" HeaderText="Updated At" />

            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>

                    <asp:LinkButton 
                        ID="btnEdit" 
                        runat="server"
                        Text="Edit"
                        CommandName="EditBrand"
                        CommandArgument='<%# Eval("Id") %>'>
                    </asp:LinkButton>

                    &nbsp; | &nbsp;

                    <asp:LinkButton 
                        ID="btnDelete" 
                        runat="server"
                        Text="Delete"
                        CommandName="DeleteBrand"
                        CommandArgument='<%# Eval("Id") %>'
                        OnClientClick="return confirm('Are you sure you want to delete this brand?');">
                    </asp:LinkButton>

                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>

</asp:Content>