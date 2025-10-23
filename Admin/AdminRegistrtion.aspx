<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminRegistrtion.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 126px;
        }
        .auto-style4 {
            width: 201px;
        }
        .auto-style5 {
            width: 162px;
        }
        .auto-style6 {
            width: 126px;
            height: 250px;
        }
        .auto-style7 {
            width: 162px;
            height: 250px;
        }
        .auto-style8 {
            width: 201px;
            height: 250px;
        }
        .auto-style9 {
            height: 250px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">Name</td>
            <td class="auto-style4">
                <asp:TextBox ID="txtadminname" runat="server" Width="250px" Height="30px" class="form-control" placeholder="Enter Full Name"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtadminname" ErrorMessage="*Please Enter your name" style="color: red;"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txtadminname" ErrorMessage="*Enter only alphabets" ForeColor="Red" ValidationExpression="^[a-zA-Z]+[ a-zA-Z-_]*$"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">Contact</td>
            <td class="auto-style4">
                <asp:TextBox ID="txtadmincontact" runat="server" Width="250px" Height="30px" class="form-control" placeholder="Enter your contact number"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtadmincontact" ErrorMessage="*Enter your contact no." style="color: red;"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtadmincontact" ErrorMessage="*Enter the contact no in format" ForeColor="Red" ValidationExpression="^[0-9]{10}$"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">E-Mail</td>
            <td class="auto-style4">
                <asp:TextBox ID="txtadminemail" runat="server" Width="250px" AutoPostBack="True" placeholder="Enter your E-mail" OnTextChanged="txtadminemail_TextChanged" Height="30px" class="form-control"></asp:TextBox>
                <br />
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtadminemail" ErrorMessage="*Enter E-mail id" style="color: red;"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtadminemail" ErrorMessage="*Enter the email in format" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                <br />
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">Password</td>
            <td class="auto-style4">
                <asp:TextBox ID="txtadminpassword" runat="server" TextMode="Password" Width="250px" Height="30px" class="form-control" placeholder="Enter your password"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtadminpassword" ErrorMessage="*Enter Password" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">Confirm Password</td>
            <td class="auto-style4">
                <asp:TextBox ID="txtadminregconfirm" TextMode="Password" runat="server" Width="250px" Height="30px" class="form-control" placeholder="Enter your passwor"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtadminregconfirm" ErrorMessage="*Confirm Your Password" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtadminpassword" ControlToValidate="txtadminregconfirm" ErrorMessage="*Password Missmatch" ForeColor="Red"></asp:CompareValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">
                <asp:Button ID="btnsave" runat="server" OnClick="btnsave_Click" Text="Save" Width="115px" CssClass="btn btn-primary"/>
                &nbsp;<asp:Button ID="btncancel" runat="server" OnClick="btncancel_Click" Text="Cancel" Width="115px" CssClass="btn btn-secondary" CausesValidation="False" />
            </td>
            <td>
                &nbsp;</td>
        </tr>

        <tr>
            <td class="auto-style6"></td>
            <td class="auto-style7"></td>
            <td class="auto-style8">
            </td>
            <td class="auto-style9">
                </td>
        </tr>

        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>

        </table>
</asp:Content>
