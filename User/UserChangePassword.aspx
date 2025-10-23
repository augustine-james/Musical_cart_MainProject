<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="UserChangePassword.aspx.cs" Inherits="MusicalInstruments.User.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 138px;
        }
        .auto-style3 {
            width: 138px;
            height: 26px;
        }
        .auto-style4 {
            height: 26px;
        }
        .auto-style5 {
            width: 248px;
        }
        .auto-style6 {
            height: 26px;
            width: 248px;
        }
        .auto-style7 {
            width: 555px;
        }
        .auto-style8 {
            width: 555px;
            height: 26px;
        }
        .auto-style9 {
            width: 555px;
            height: 51px;
        }
        .auto-style10 {
            width: 138px;
            height: 51px;
        }
        .auto-style11 {
            width: 248px;
            height: 51px;
        }
        .auto-style12 {
            height: 51px;
        }
        .auto-style13 {
            width: 555px;
            height: 46px;
        }
        .auto-style14 {
            width: 138px;
            height: 46px;
        }
        .auto-style15 {
            width: 248px;
            height: 46px;
        }
        .auto-style16 {
            height: 46px;
        }
        .auto-style17 {
            width: 555px;
            height: 43px;
        }
        .auto-style18 {
            width: 138px;
            height: 43px;
        }
        .auto-style19 {
            width: 248px;
            height: 43px;
        }
        .auto-style20 {
            height: 43px;
        }
        .auto-style21 {
            width: 555px;
            height: 20px;
        }
        .auto-style22 {
            width: 138px;
            height: 20px;
        }
        .auto-style23 {
            height: 20px;
            width: 248px;
        }
        .auto-style24 {
            height: 20px;
        }
        .auto-style25 {
            width: 555px;
            height: 304px;
        }
        .auto-style26 {
            width: 138px;
            height: 304px;
        }
        .auto-style27 {
            width: 248px;
            height: 304px;
        }
        .auto-style28 {
            height: 304px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style9"></td>
            <td class="auto-style10"></td>
            <td class="auto-style11">
            </td>
            <td class="auto-style12">
            </td>
        </tr>
        <tr>
            <td class="auto-style13"></td>
            <td class="auto-style14">
                <asp:Label ID="Label1" runat="server" ForeColor="#006666" Text="Current Password" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style15">
                <asp:TextBox ID="txtuserpwd" runat="server" Width="240px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style16">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtuserpwd" ErrorMessage="*Enter your password" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style13"></td>
            <td class="auto-style14">
                <asp:Label ID="Label2" runat="server" ForeColor="#006666" Text="New Password" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style15">
                <asp:TextBox ID="txtusernewpwd" runat="server" Width="240px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style16">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtusernewpwd" ErrorMessage="*Enter new password" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style17"></td>
            <td class="auto-style18">
                <asp:Label ID="Label3" runat="server" ForeColor="#006666" Text="Confirm Password" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style19">
                <asp:TextBox ID="txtusercnfmpwd" runat="server" Width="240px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style20">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtusercnfmpwd" ErrorMessage="*Confirm your password" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
            </td>
        </tr>
        <tr>
            <td class="auto-style21"></td>
            <td class="auto-style22"></td>
            <td class="auto-style23">
                <asp:Label ID="lbluserpwdmsg" runat="server" ForeColor="Red"></asp:Label>
            </td>
            <td class="auto-style24">
                </td>
        </tr>
        <tr>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">
                <asp:Button ID="txtuserpwdsave" runat="server" Text="Save" Width="100px" OnClick="txtuserpwdsave_Click" class="btn btn-primary"/>
                &nbsp;<asp:Button ID="txtuserpwdcancel" runat="server" Text="Cancel" Width="110px" OnClick="txtuserpwdcancel_Click" class="btn btn-danger" CausesValidation="False"/>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style8">&nbsp;</td>
            <td class="auto-style3"></td>
            <td class="auto-style6">
                <asp:Label ID="lblpass" runat="server" Font-Bold="True" ForeColor="#006666"></asp:Label>
            </td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style25"></td>
            <td class="auto-style26"></td>
            <td class="auto-style27">
            </td>
            <td class="auto-style28">
                </td>
        </tr>
        <tr>
            <td class="auto-style8">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style6">
                &nbsp;</td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
