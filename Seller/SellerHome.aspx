<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="SellerHome.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style10 {
            height: 4px;
        }
        .auto-style11 {
            width: 874px;
            height: 4px;
        }
        .auto-style12 {
            height: 4px;
            width: 242px;
        }
        .auto-style13 {
            width: 242px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   

    <table class="w-100">
                    <tr>
                        <td class="auto-style10">
                        <td class="auto-style12">
                        <td class="auto-style11">
                            </td>
                        <td class="auto-style10">
                            </td>
                    </tr>
                    <tr>
                        <td>
                           
                            &nbsp;</td>
                        <td class="auto-style13">
                           
                           <h2> <asp:Label ID="lblsellername" runat="server" Font-Bold="True" ForeColor="#FFCC00"></asp:Label></h2>
                           
                        </td>
                        <td class="auto-style2">
                          <h2>  <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="You are a seller Now you can sell your instruments"></asp:Label></h2>
                        </td>
                        <td>
                            <asp:Button ID="Button1" runat="server" Text="LogOut" class="btn btn-primary" OnClick="Button1_Click"/>
                        </td>
                    </tr>
                </table>

   

    <asp:Image ID="Image1" runat="server" Height="900px" ImageUrl="~/Seller/images/dd.jpeg" Width="1410px" />
   
    
   

   

</asp:Content>
