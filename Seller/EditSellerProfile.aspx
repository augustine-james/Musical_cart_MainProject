<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="EditSellerProfile.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <style type="text/css">
    .auto-style4 {
        width: 19px;
        height: 62px;
    }
    .auto-style6 {
        width: 179px;
    }
    .auto-style7 {
        width: 314px;
    }
    .auto-style8 {
        width: 314px;
        height: 57px;
    }
    .auto-style9 {
        width: 179px;
        height: 57px;
    }
    .auto-style10 {
        height: 57px;
    }
    .auto-style11 {
        width: 314px;
        height: 62px;
    }
    .auto-style12 {
        width: 179px;
        height: 62px;
    }
    .auto-style13 {
        height: 62px;
    }
    .auto-style14 {
        width: 314px;
        height: 53px;
    }
    .auto-style15 {
        width: 179px;
        height: 53px;
    }
    .auto-style16 {
        height: 53px;
    }
    .auto-style17 {
        width: 314px;
        height: 58px;
    }
    .auto-style18 {
        width: 179px;
        height: 58px;
    }
    .auto-style19 {
        height: 58px;
    }
    .auto-style20 {
        width: 314px;
        height: 56px;
    }
    .auto-style21 {
        width: 179px;
        height: 56px;
    }
    .auto-style22 {
        height: 56px;
    }
</style>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style25">
        <tr>
            <td class="auto-style8"></td>
            <td class="auto-style9"></td>
            <td class="auto-style9"></td>
            <td class="auto-style10"></td>
            <td class="auto-style10"></td>
        </tr>
        <tr>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Black" Text="Name"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtsellereditname" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style39">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtsellereditname" ErrorMessage="*Enter your name here" style="color: red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style27">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11"></td>
            <td class="auto-style12">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="Contact No."></asp:Label>
            </td>
            <td class="auto-style4">
                <asp:TextBox ID="txtsellereditcontact" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style13">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtsellereditcontact" ErrorMessage="*Enter your contact no." style="color: red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtsellereditcontact" ErrorMessage="*Enter contact no. in format" ValidationExpression="^[0-9]{10}$" style="color: red"></asp:RegularExpressionValidator>
            </td>
            <td class="auto-style13">
                </td>
        </tr>
        <tr>
            <td class="auto-style14"></td>
            <td class="auto-style15">
                <asp:Label ID="Label3" runat="server" Font-Bold="True" ForeColor="Black" Text="Profile Photo"></asp:Label>
            </td>
            <td class="auto-style16">
                <asp:FileUpload ID="flpsellereditprofile" runat="server" Width="270px" Height="40px" class="form-control"/>
            </td>
            <td class="auto-style16">
                </td>
            <td class="auto-style16">
                </td>
        </tr>
        <tr>
            <td class="auto-style17"></td>
            <td class="auto-style18">
                <asp:Label ID="Label4" runat="server" Font-Bold="True" ForeColor="Black" Text="Proof Of Organization"></asp:Label>
            </td>
            <td class="auto-style19">
                <asp:FileUpload ID="flpsellereditorg" runat="server" Width="270px" Height="40px" class="form-control"/>
            </td>
            <td class="auto-style19">
                </td>
            <td class="auto-style19">
                </td>
        </tr>
        <tr>
            <td class="auto-style11"></td>
            <td class="auto-style12">
                <asp:Label ID="Label5" runat="server" Font-Bold="True" ForeColor="Black" Text="Proof Of Identity"></asp:Label>
            </td>
            <td class="auto-style13">
                <asp:FileUpload ID="flpsellereditid" runat="server" Width="270px" Height="40px" class="form-control"/>
            </td>
            <td class="auto-style13">
                </td>
            <td class="auto-style13">
                </td>
        </tr>
        <tr>
            <td class="auto-style20"></td>
            <td class="auto-style21">
                <asp:Label ID="Label6" runat="server" Text="Account No." Font-Bold="True" ForeColor="Black"></asp:Label>
            </td>
            <td class="auto-style22">
                <asp:TextBox ID="txteditacc" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style22">
                 
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txteditacc" ErrorMessage="*" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                 <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
                    ControlToValidate="txteditacc" ErrorMessage="Card not valid (16 Digits required)" 
                    ValidationExpression="^[0-9]{16}$" ForeColor="Red"></asp:RegularExpressionValidator>
            </td>
            <td class="auto-style22">
                 
                </td>
        </tr>
        <tr>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td>
                <asp:Button ID="btnsellerupdate" runat="server" OnClick="btnsellerupdate_Click" Text="Update" Width="130px" class="btn btn-primary"/>
                <asp:Button ID="btnsellercancel" runat="server" Text="Cancel" Width="130px" CausesValidation="False" class="btn btn-danger"/>
            </td>
            <td class="auto-style39">
                &nbsp;</td>
            <td class="auto-style27">
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
