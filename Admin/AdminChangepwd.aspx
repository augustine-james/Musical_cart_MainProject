<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminChangepwd.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm25" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
    <style type="text/css">
        .auto-style1 {
            width: 12px;
        }
        .auto-style2 {
            width: 377px;
        }
    .auto-style3 {
        height: 27px;
    }
    .auto-style4 {
        width: 377px;
        height: 230px;
    }
    .auto-style5 {
        width: 12px;
        height: 230px;
    }
    .auto-style6 {
        height: 32px;
    }
    .auto-style7 {
        height: 36px;
    }
    .auto-style8 {
        height: 38px;
    }
    .auto-style9 {
        height: 40px;
    }
    .auto-style10 {
        height: 230px;
    }
    </style>
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style25">
        <tr>
            <td class="auto-style9"></td>
            <td class="auto-style2"></td>
            <td class="auto-style27"></td>
            <td class="auto-style31"></td>
            <td class="auto-style3"></td>
            <td class="auto-style1"></td>
        </tr>
        <tr>
            <td class="auto-style11"></td>
            <td class="auto-style2"></td>
            <td class="auto-style13">
                <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Black" Text="Current Password"></asp:Label>
            </td>
            <td class="auto-style32">
                <asp:TextBox ID="txtsellerpwd" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style3">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtsellerpwd" ErrorMessage="*Fill the password" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style1"></td>
        </tr>
        <tr>
            <td class="auto-style17"></td>
            <td class="auto-style2"></td>
            <td class="auto-style47">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="New Password"></asp:Label>
            </td>
            <td class="auto-style44">
                <asp:TextBox ID="txtsellernewpwd" runat="server" Width="270px" Height="30px" class="form-control" TextMode="Password"></asp:TextBox>
            </td>
            <td class="auto-style3">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtsellernewpwd" ErrorMessage="*Fill new password" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style1"></td>
        </tr>
        <tr>
            <td class="auto-style21"></td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label3" runat="server" Font-Bold="True" ForeColor="Black" Text="Confirm Password"></asp:Label>
            </td>
            <td class="auto-style34">
                <asp:TextBox ID="txtsellercnfmpwd" runat="server" Width="270px" Height="30px" class="form-control" TextMode="Password"></asp:TextBox>
            </td>
            <td class="auto-style3">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtsellercnfmpwd" ErrorMessage="*Confirm your password" ForeColor="Red"></asp:RequiredFieldValidator>
                <br /></td>
            <td class="auto-style1">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style7"></td>
            <td class="auto-style2"></td>
            <td class="auto-style25"></td>
            <td class="auto-style37">
                <asp:Label ID="lblsellerpwdmsg" runat="server" ForeColor="Red"></asp:Label>
            </td>
            <td class="auto-style3"></td>
            <td class="auto-style1"></td>
        </tr>
        <tr>
            <td class="auto-style43">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style34">
                <asp:Button ID="txtsellerpwdsave" runat="server" Text="Save" Width="130px" OnClick="txtuserpwdsave_Click" cssclass="btn btn-primary" />
                <asp:Button ID="txtsellerpwdcancel" runat="server" Text="Cancel" Width="130px" OnClick="txtuserpwdcancel_Click" CausesValidation="False" class="btn btn-secondary"/>
            </td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style8">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style6"></td>
            <td class="auto-style34">
                <asp:Label ID="lblpass" runat="server" Font-Bold="True" ForeColor="#006666"></asp:Label>
            </td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style10"></td>
            <td class="auto-style4"></td>
            <td class="auto-style10"></td>
            <td class="auto-style10">
            </td>
            <td class="auto-style10"></td>
            <td class="auto-style5"></td>
        </tr>
        <tr>
            <td class="auto-style8">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style34">
                &nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
        </tr>
    </table>
</asp:Content>
