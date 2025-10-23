<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="SellerChangePassword.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
   
    
    <style type="text/css">
    .auto-style3 {
        width: 987px;
    }
    .auto-style4 {
        width: 1137px;
    }
    .auto-style6 {
        width: 1107px;
    }
    .auto-style7 {
        width: 14px;
        height: 30px;
    }
    .auto-style8 {
        width: 17px;
    }
    .auto-style9 {
        width: 36px;
        height: 56px;
    }
    .auto-style10 {
        width: 1344px;
    }
    .auto-style11 {
        height: 46px;
    }
    .auto-style12 {
        width: 1344px;
        height: 46px;
    }
    .auto-style13 {
        width: 1107px;
        height: 46px;
    }
    .auto-style15 {
        width: 1137px;
        height: 46px;
    }
    .auto-style16 {
        width: 987px;
        height: 46px;
    }
    .auto-style17 {
        height: 54px;
    }
    .auto-style21 {
        width: 1137px;
        height: 39px;
    }
    .auto-style25 {
        width: 1107px;
        height: 30px;
    }
    .auto-style26 {
        width: 1344px;
        height: 56px;
    }
    .auto-style27 {
        width: 1107px;
        height: 56px;
    }
    .auto-style29 {
        width: 1137px;
        height: 56px;
    }
    .auto-style30 {
        width: 987px;
        height: 56px;
    }
    .auto-style31 {
        width: 478px;
        height: 56px;
    }
    .auto-style32 {
        width: 478px;
        height: 46px;
    }
    .auto-style34 {
        width: 478px;
    }
    .auto-style35 {
        width: 1344px;
        height: 30px;
    }
    .auto-style37 {
        width: 478px;
        height: 30px;
    }
    .auto-style39 {
        width: 987px;
        height: 30px;
    }
    .auto-style41 {
        width: 1137px;
        height: 30px;
    }
    .auto-style42 {
        width: 1344px;
        height: 54px;
    }
    .auto-style43 {
        width: 1107px;
        height: 55px;
    }
    .auto-style44 {
        width: 478px;
        height: 54px;
    }
    .auto-style45 {
        width: 1137px;
        height: 54px;
    }
    .auto-style46 {
        width: 987px;
        height: 54px;
    }
    .auto-style47 {
        width: 1107px;
        height: 54px;
    }
</style>
    
   
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style25">
        <tr>
            <td class="auto-style9"></td>
            <td class="auto-style26"></td>
            <td class="auto-style27"></td>
            <td class="auto-style31">
            </td>
            <td class="auto-style29">
            </td>
            <td class="auto-style30">
                </td>
        </tr>
        <tr>
            <td class="auto-style11"></td>
            <td class="auto-style12">
                </td>
            <td class="auto-style13">
                <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Black" Text="Current Password"></asp:Label>
            </td>
            <td class="auto-style32">
                <asp:TextBox ID="txtsellerpwd" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style15">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtsellerpwd" ErrorMessage="*Fill the password" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style16">
                </td>
        </tr>
        <tr>
            <td class="auto-style17"></td>
            <td class="auto-style42">
                </td>
            <td class="auto-style47">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="New Password"></asp:Label>
            </td>
            <td class="auto-style44">
                <asp:TextBox ID="txtsellernewpwd" runat="server" Width="270px" Height="30px" class="form-control" TextMode="Password"></asp:TextBox>
            </td>
            <td class="auto-style45">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtsellernewpwd" ErrorMessage="*Fill new password" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style46">
                </td>
        </tr>
        <tr>
            <td class="auto-style21"></td>
            <td class="auto-style10">
                &nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label3" runat="server" Font-Bold="True" ForeColor="Black" Text="Confirm Password"></asp:Label>
            </td>
            <td class="auto-style34">
                <asp:TextBox ID="txtsellercnfmpwd" runat="server" Width="270px" Height="30px" class="form-control" TextMode="Password"></asp:TextBox>
            </td>
            <td class="auto-style4">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtsellercnfmpwd" ErrorMessage="*Confirm your password" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
            </td>
            <td class="auto-style3">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style7"></td>
            <td class="auto-style35"></td>
            <td class="auto-style25"></td>
            <td class="auto-style37">
                <asp:Label ID="lblsellerpwdmsg" runat="server" ForeColor="Red"></asp:Label>
            </td>
            <td class="auto-style41">
                </td>
            <td class="auto-style39">
                </td>
        </tr>
        <tr>
            <td class="auto-style43">&nbsp;</td>
            <td class="auto-style10">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style34">
                <asp:Button ID="txtsellerpwdsave" runat="server" Text="Save" Width="130px" OnClick="txtuserpwdsave_Click" class="btn btn-primary"/>
                <asp:Button ID="txtsellerpwdcancel" runat="server" Text="Cancel" Width="130px" OnClick="txtuserpwdcancel_Click" CausesValidation="False" class="btn btn-danger"/>
            </td>
            <td class="auto-style4">
                &nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style8">&nbsp;</td>
            <td class="auto-style10">&nbsp;</td>
            <td class="auto-style6"></td>
            <td class="auto-style34">
                <asp:Label ID="lblpass" runat="server" Font-Bold="True" ForeColor="#006666"></asp:Label>
            </td>
            <td class="auto-style4">
                &nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
