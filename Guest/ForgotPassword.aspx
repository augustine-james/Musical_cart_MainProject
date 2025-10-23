<%@ Page Title="" Language="C#" MasterPageFile="~/Guest/GuestMaster.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="MusicalInstruments.Guest.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 564px;
        }
        .auto-style2 {
            width: 135px;
        }
        .auto-style3 {
            width: 288px;
        }
        .auto-style4 {
            width: 564px;
            height: 38px;
        }
        .auto-style5 {
            width: 135px;
            height: 38px;
        }
        .auto-style6 {
            width: 288px;
            height: 38px;
        }
        .auto-style7 {
            width: 564px;
            height: 61px;
        }
        .auto-style8 {
            width: 135px;
            height: 61px;
        }
        .auto-style9 {
            width: 288px;
            height: 61px;
        }
        .auto-style10 {
            width: 564px;
            height: 513px;
        }
        .auto-style11 {
            width: 135px;
            height: 513px;
        }
        .auto-style12 {
            width: 288px;
            height: 513px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style7"></td>
            <td class="auto-style8"></td>
            <td class="auto-style9"></td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label1" runat="server" Text="Enter Your E-mail" Font-Bold="True" ForeColor="#006666"></asp:Label>
            </td>
            <td class="auto-style3">
                <asp:TextBox ID="txtforgotemail" runat="server" class="form-control" Height="40px" Width="270px"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtforgotemail" ErrorMessage="*Enter Your E-mail" style="color: red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtforgotemail" ErrorMessage="*Enter Email in Correct Format" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" style="color: red;"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4"></td>
            <td class="auto-style5"></td>
            <td class="auto-style6">
                &nbsp;&nbsp;
                <asp:Button ID="btnsubmit" runat="server" OnClick="btnsubmit_Click" Text="Send Password" Width="250px" cssclass="btn btn-primary" Height="44px"/>
            </td>
        </tr>
        <tr>
            <td class="auto-style10"></td>
            <td class="auto-style11"></td>
            <td class="auto-style12">
                </td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
