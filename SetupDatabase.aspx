<%@ Page Title="Database Setup" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SetupDatabase.aspx.cs" Inherits="ChapterHaven.SetupDatabase" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div style="padding: 20px;">
        <h2>Database Setup</h2>
        <asp:Label ID="lblMessage" runat="server" Text="Click the button to create database tables"></asp:Label>
        <br /><br />
        <asp:Button ID="btnSetup" runat="server" Text="Create Database Tables" OnClick="btnSetup_Click" />
    </div>
</asp:Content>