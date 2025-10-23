<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="InstrumentView.aspx.cs" Inherits="MusicalInstruments.User.WebForm13" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
            width: 46px;
        }
        .auto-style3 {
            width: 166px;
        }
        .auto-style4 {
            width: 264px;
        }
        .auto-style7 {
            width: 1301px;
        }
        .auto-style8 {
            width: 831px;
        }
        .auto-style14 {
            width: 422px;
        }
        .auto-style18 {
            width: 88px;
        }
        .auto-style19 {
            width: 1229px;
        }
        .auto-style21 {
            width: 88px;
            height: 248px;
        }
        .auto-style22 {
            width: 166px;
            height: 248px;
        }
        .auto-style23 {
            width: 1632px;
        }
    .auto-style24 {
        width: 272px;
    }
    .auto-style25 {
        width: 122px;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

   <table>
        </table>
       <table class="w-100">
           <tr>
               <td class="auto-style18">&nbsp;</td>
               <td class="auto-style3">&nbsp;</td>
               <td>&nbsp;</td>
               <td>&nbsp;</td>
               <td>&nbsp;</td>
               <td>&nbsp;</td>
           </tr>
           <tr>
               <td class="auto-style21"></td>
               <td class="auto-style22"><table class="auto-style7">
        <tr>
            <td class="auto-style19">&nbsp;</td>
            <td class="auto-style14"></td>
            <td class="auto-style8">
            </td>
            <td class="auto-style23"></td>
            <td class="auto-style24">
            </td>
            <td class="auto-style25">
            </td>
            <td class="auto-style4">
            </td>
        </tr>
        <tr>
            <td class="auto-style19">
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Label ID="Label1" runat="server" Text="Choose Category :" ForeColor="#006666" Font-Bold="True" ></asp:Label>
            </td>
            <td class="auto-style14">
                <asp:DropDownList ID="ddlusercategory" runat="server"  Width="200px" AutoPostBack="True"   Height="35px" class="form-control" OnSelectedIndexChanged="ddlusercategory_SelectedIndexChanged">
                </asp:DropDownList>
            </td>
            <td class="auto-style8">
                &nbsp;<asp:Label ID="Label2" runat="server" Text="Choose Brand :" ForeColor="#006666" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style23">
                <asp:DropDownList ID="ddluserbrand"  Height="35px" class="form-control" runat="server" Width="200px" OnSelectedIndexChanged="ddluserbrand_SelectedIndexChanged" AutoPostBack="True" >
                </asp:DropDownList>
            </td>
            <td class="auto-style24">
                <asp:TextBox ID="txtinssearch" runat="server" Width="150px" Height="30px" class="form-control" placeholder="Search"></asp:TextBox>
            </td>
            <td class="auto-style25">
                <asp:ImageButton ID="imgbutton" runat="server" Height="27px" ImageUrl="~/User/images/search.png" Width="100px" BorderStyle="Groove" OnClick="imgbutton_Click" />
            </td>
            <td class="auto-style4">
                <asp:ImageButton ID="ImageButton1" runat="server" Height="27px" ImageUrl="~/User/images/viewall.png" Width="90px" BorderStyle="Groove" OnClick="ImageButton1_Click" CausesValidation="False" />
            </td>
        </tr>
        <tr>
            <td class="auto-style19">&nbsp;</td>
            <td class="auto-style14">
                &nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td class="auto-style23">
                &nbsp;</td>
            <td class="auto-style24">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*Fill the search bar" ForeColor="Red" ControlToValidate="txtinssearch"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style25">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
        </tr>
    </table>
    <table class="auto-style1">
        <tr>
            <td class="auto-style30">
       <asp:DataList ID="dtlinstrument" runat="server" Height="293px" Width="310px" RepeatColumns="5" RepeatDirection="Horizontal" OnItemCommand="dtlinstrument_ItemCommand" EmptyDataText="No Record Found!!!">
           <ItemTemplate>
               <table class="w-100">
                   <tr>
                       <td style="text-align:center; background-color:#0c7e5b">
                           <asp:Label  ID="lblinsname" runat="server" Text='<%# Eval("instrument_name") %>' Font-Bold="True" ForeColor="White"></asp:Label>
                       </td>
                   </tr>
                   <tr>
                       <td> <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="270" height="270" bordercolor="#5F98F3" borderwidth="1px"/></td>
                   </tr>
                   <tr>
                       <td style="text-align:center; background-color:#0c7e5b">
                           <asp:Label ID="Label3" runat="server" Text="Price :" Font-Bold="True" ForeColor="White"></asp:Label>
                           <asp:Label ID="lblinsprice" runat="server" Text='<%# Eval("instrument_price") %>' Font-Bold="True" ForeColor="White"></asp:Label>
                       </td>
                   </tr>
                   <tr>
                       <td style="text-align:center; background-color:#0c7e5b">
                           <asp:Label ID="Label4" runat="server" Text="Description :" Font-Bold="True" ForeColor="White"></asp:Label>
                           <asp:Label ID="lblinsdes" runat="server" Text='<%# Eval("instrument_description") %>' Font-Bold="True" ForeColor="White"></asp:Label>
                       </td>
                   </tr>
                   <tr>
                       <td style="text-align:center">
                           <asp:LinkButton ID="lbtnseedtails" runat="server" CommandArgument='<%# Eval("instrument_id") %>' CommandName="see" CausesValidation="False" ForeColor="#0000CC">See Details</asp:LinkButton>
                       </td>
                   </tr>
                   <tr>
                       <td style="text-align:center">&nbsp;</td>
                   </tr>
                   <tr>
                       <td style="text-align:center">&nbsp;</td>
                   </tr>
               </table>
           </ItemTemplate>
       </asp:DataList>
      
               
    </table>
              
           </table>
      
    </asp:Content>
