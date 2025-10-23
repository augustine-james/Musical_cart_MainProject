<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ComplaintReply.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm14" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style3 {
            width: 214px;
        }
    .auto-style4 {
        width: 194px;
    }
    .auto-style5 {
        width: 236px;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">Complaint Title</td>
            <td class="auto-style3">
                <asp:TextBox ID="txtreplytitle" runat="server" Width="250px" ReadOnly="True"></asp:TextBox>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">Complaint Description</td>
            <td class="auto-style3">
                <asp:TextBox ID="txtreplydes" runat="server" TextMode="MultiLine" Width="250px" ReadOnly="True"></asp:TextBox>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">Reply</td>
            <td class="auto-style3">
                <asp:TextBox ID="txtreplysolution" runat="server" TextMode="MultiLine" Width="250px"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtreplysolution" ErrorMessage="*Please type the Solution" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style3">
                <asp:Button ID="btneditsend" runat="server" OnClick="btneditsend_Click" Text="Send " Width="100px" CssClass="btn btn-primary"/>
                <asp:Button ID="btnreplycancel" runat="server"  Text="Cancel" Width="100px" CausesValidation="False" CssClass="btn btn-secondary"/>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style3">
                <asp:Label ID="lblreplymsg" runat="server" style="color: lawngreen;"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
