<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="EditProfile.aspx.cs" Inherits="MusicalInstruments.User.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 66px;
        }
        .auto-style3 {
            width: 220px;
        }
        .auto-style5 {
            width: 596px;
        }
        .auto-style6 {
            width: 596px;
            height: 6px;
        }
        .auto-style7 {
            width: 66px;
            height: 6px;
        }
        .auto-style8 {
            width: 220px;
            height: 6px;
        }
        .auto-style9 {
            height: 6px;
        }
        .auto-style10 {
            width: 596px;
            height: 352px;
        }
        .auto-style11 {
            width: 66px;
            height: 352px;
        }
        .auto-style12 {
            width: 220px;
            height: 352px;
        }
        .auto-style13 {
            height: 352px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label1" runat="server" ForeColor="#339966" Text="Name" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style3">
                <asp:TextBox ID="txtname" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtname" ErrorMessage="*Enter your name here" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label2" runat="server" ForeColor="#339966" Text="Conatct" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style3">
                <asp:TextBox ID="txtconatct" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtconatct" ErrorMessage="*Enter your contact no." ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtconatct" ErrorMessage="*Enter contact no. in format" ForeColor="Red" ValidationExpression="^[0-9]{10}$"></asp:RegularExpressionValidator>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label3" runat="server" ForeColor="#339966" Text="Gender" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style3">
                <asp:RadioButtonList ID="rbtneditgender" runat="server" RepeatDirection="Horizontal" Width="200px">
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>
                </asp:RadioButtonList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="rbtneditgender" ErrorMessage="*Select your gender" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label4" runat="server" ForeColor="#339966" Text="Photo" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style3">
                <asp:FileUpload ID="flpedituser" runat="server" Width="250px" Height="30px" class="form-control"/>
            </td>
            <td>
                &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style6"></td>
            <td class="auto-style7"></td>
            <td class="auto-style8">
            </td>
            <td class="auto-style9">
                </td>
            <td class="auto-style9"></td>
            <td class="auto-style9"></td>
            <td class="auto-style9"></td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                <asp:Button ID="btnupdate" runat="server" OnClick="btnupdate_Click" Text="Update" Width="110px" class="btn btn-primary" />
                &nbsp;<asp:Button ID="btncancel" runat="server" Text="Cancel" Width="110px" CausesValidation="False" class="btn btn-danger"/>
            </td>
            <td>
                &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style10"></td>
            <td class="auto-style11"></td>
            <td class="auto-style12"></td>
            <td class="auto-style13"></td>
            <td class="auto-style13"></td>
            <td class="auto-style13"></td>
            <td class="auto-style13"></td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
