<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 357px;
    }
        .auto-style2 {
            width: 146px;
        }
        .auto-style3 {
            width: 146px;
            height: 38px;
        }
        .auto-style4 {
            width: 357px;
            height: 38px;
        }
        .auto-style5 {
            height: 38px;
        }
        .auto-style6 {
            width: 146px;
            height: 736px;
        }
        .auto-style7 {
            width: 357px;
            height: 736px;
        }
        .auto-style8 {
            height: 736px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
       

    <table class="w-100">
    <tr>
        <td class="auto-style3"></td>
        <td class="auto-style4">
        </td>
        <td class="auto-style5">
        </td>
    </tr>
    <tr>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style1">
           <H2> <asp:Label ID="lbladminname" runat="server"></asp:Label></H2>
        </td>
        <td>
         <H2>   <asp:Label ID="Label2" runat="server" ForeColor="#990099" Text=" You are an Administrator now"></asp:Label></H2>
        </td>
    </tr>
    <tr>
        <td class="auto-style6"></td>
        <td class="auto-style7">
        </td>
        <td class="auto-style8">
        </td>
    </tr>
    <tr>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style1">
            &nbsp;</td>
        <td>
            &nbsp;</td>
    </tr>
</table>
    
       

</asp:Content>
