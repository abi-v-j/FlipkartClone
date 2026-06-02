<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Shared/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="FlipkartClone.Web.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="PageTitle" runat="server">
    Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageHeader" runat="server">
    Admin Dashboard
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card">
        <h2>Welcome to Admin Dashboard</h2>
        <p>This is the main admin panel for your Flipkart clone.</p>
    </div>

</asp:Content>