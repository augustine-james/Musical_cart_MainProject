<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="ComplaintPost.aspx.cs" Inherits="MusicalInstruments.User.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 144px;
        }
        .auto-style5 {
            width: 207px;
        }
        .auto-style6 {
            width: 518px;
        }
        .auto-style7 {
            width: 518px;
            height: 8px;
        }
        .auto-style8 {
            width: 144px;
            height: 8px;
        }
        .auto-style9 {
            width: 207px;
            height: 8px;
        }
        .auto-style10 {
            height: 8px;
        }
        .auto-style11 {
            width: 518px;
            height: 47px;
        }
        .auto-style12 {
            width: 144px;
            height: 47px;
        }
        .auto-style13 {
            width: 207px;
            height: 47px;
        }
        .auto-style14 {
            height: 47px;
        }
        .auto-style15 {
            width: 518px;
            height: 50px;
        }
        .auto-style16 {
            width: 144px;
            height: 50px;
        }
        .auto-style17 {
            width: 207px;
            height: 50px;
        }
        .auto-style18 {
            height: 50px;
        }
        .auto-style19 {
            width: 518px;
            height: 397px;
        }
        .auto-style20 {
            width: 144px;
            height: 397px;
        }
        .auto-style21 {
            width: 207px;
            height: 397px;
        }
        .auto-style22 {
            height: 397px;
        }
        .auto-style23 {
            width: 518px;
            height: 67px;
        }
        .auto-style24 {
            width: 144px;
            height: 67px;
        }
        .auto-style25 {
            width: 207px;
            height: 67px;
        }
        .auto-style26 {
            height: 67px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style23"></td>
            <td class="auto-style24"></td>
            <td class="auto-style25">
                </td>
            <td class="auto-style26">
                </td>
        </tr>
        <tr>
            <td class="auto-style11"></td>
            <td class="auto-style12">
                <asp:Label ID="Label1" runat="server" ForeColor="#006666" Text="Complaint Title" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style13">
                <asp:TextBox ID="txtcomplainttitle" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style14">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtcomplainttitle" ErrorMessage="*Enter complaint title" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style15"></td>
            <td class="auto-style16">
                <asp:Label ID="Label2" runat="server" ForeColor="#006666" Text="Complaint Content" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style17">
                <asp:TextBox ID="txtcomplaintcont" runat="server" TextMode="MultiLine" Width="250px" Height="50px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style18">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtcomplaintcont" ErrorMessage="*Please fill the content" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style7"></td>
            <td class="auto-style8"></td>
            <td class="auto-style9"></td>
            <td class="auto-style10"></td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">
                <asp:Button ID="btncomplaint" runat="server" OnClick="btncomplaint_Click" Text="Post" Width="100px" class="btn btn-primary"/>
                <asp:Button ID="btncomplaintcancel" runat="server" OnClick="btncomplaintcancel_Click" Text="Cancel" Width="110px" CausesValidation="False" class="btn btn-danger"/>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">
                <asp:Label ID="lblcomplaint" runat="server" Style="color: green"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style19"></td>
            <td class="auto-style20"></td>
            <td class="auto-style21">
            </td>
            <td class="auto-style22">
                </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
