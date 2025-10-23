<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="ViewSellerProfile.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 140px;
        }
        .auto-style7 {
            height: 27px;
        }
        .auto-style8 {
        width: 140px;
    }
        .auto-style9 {
            width: 140px;
            height: 27px;
        }
    .auto-style10 {
        width: 495px;
    }
    .auto-style11 {
        width: 105px;
    }
    .auto-style12 {
        width: 105px;
        height: 27px;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        </table>
    <p>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Image ID="imgselphoto" runat="server" Height="130px" Width="130px" CssClass="logo rounded-circle mb-5" />
    </p>
    <p>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:LinkButton ID="LinkButton1" runat="server" ForeColor="#3399FF" OnClick="LinkButton1_Click">View Photo</asp:LinkButton>
        &nbsp;</p>
    <p>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
    <table class="auto-style10">
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style8">
                <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Black" Text="Name"></asp:Label>
            </td>
            <td>
                <asp:Label ID="lblselname" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style12"></td>
            <td class="auto-style9">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="Contact No."></asp:Label>
            </td>
            <td class="auto-style7">
                <asp:Label ID="lblselcontact" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style8">
                <asp:Label ID="Label3" runat="server" Font-Bold="True" ForeColor="Black" Text="E-Mail"></asp:Label>
            </td>
            <td>
                <asp:Label ID="lblselmail" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style8">
                <asp:Label ID="Label4" runat="server" Font-Bold="True" ForeColor="Black" Text="State"></asp:Label>
            </td>
            <td>
                <asp:Label ID="lblselstate" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style8">
                <asp:Label ID="Label5" runat="server" Font-Bold="True" ForeColor="Black" Text="District"></asp:Label>
            </td>
            <td>
                <asp:Label ID="lblseldistrict" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style8">
                <asp:Label ID="Label6" runat="server" Font-Bold="True" ForeColor="Black" Text="Place"></asp:Label>
            </td>
            <td>
                <asp:Label ID="lblselpalce" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style8">
                <asp:Label ID="Label7" runat="server" Font-Bold="True" ForeColor="Black" Text="Account No."></asp:Label>
            </td>
            <td>
                <asp:Label ID="lblselleraccno" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
