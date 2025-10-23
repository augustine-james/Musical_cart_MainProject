<%@ Page Title="" Language="C#" MasterPageFile="~/Guest/GuestMaster.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="MusicalInstruments.Guest.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 597px;
        }
        .auto-style2 {
            width: 89px;
            height: 50px;
        }
        .auto-style3 {
            width: 120px;
        }
        .auto-style4 {
            width: 597px;
            height: 50px;
        }
        .auto-style5 {
            width: 120px;
            height: 50px;
        }
        .auto-style6 {
            width: 597px;
            height: 542px;
        }
        .auto-style7 {
            width: 120px;
            height: 542px;
        }
        .auto-style8 {
            width: 597px;
            height: 63px;
        }
        .auto-style9 {
            width: 120px;
            height: 63px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style8"></td>
            <td class="auto-style9"></td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style3">
                <h6><asp:Label ID="Label1" runat="server" ForeColor="#006600" Text="Who you are:" Font-Bold="True"></asp:Label></h6>
            </td>
            <td>
                <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal" Width="186px" Height="50px">
                    <asp:ListItem>User</asp:ListItem>
                    <asp:ListItem>Seller</asp:ListItem>
                </asp:RadioButtonList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="RadioButtonList1" ErrorMessage="*Choose who are you" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style4"></td>
            <td class="auto-style5"></td>
            <td class="auto-style2">
                <asp:Button ID="btnstkhldrsubmit" runat="server" OnClick="btnstkhldrsubmit_Click" Text="Submit" Width="160px" class="btn btn-primary-hover-outline"/>
            </td>
        </tr>
        <tr>
            <td class="auto-style6"></td>
            <td class="auto-style7"></td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
        </tr>
    </table>
</asp:Content>
