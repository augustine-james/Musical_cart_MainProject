<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="PostFeedback.aspx.cs" Inherits="MusicalInstruments.User.WebForm14" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
            width: 87px;
        }
        .auto-style2 {
            width: 460px;
        }
        .auto-style3 {
            width: 460px;
            height: 74px;
        }
        .auto-style4 {
            width: 87px;
            height: 74px;
        }
        .auto-style5 {
            height: 74px;
        }
        .auto-style6 {
            height: 74px;
            width: 325px;
        }
        .auto-style7 {
            width: 325px;
        }
        .auto-style8 {
            width: 460px;
            height: 393px;
        }
        .auto-style9 {
            width: 87px;
            height: 393px;
        }
        .auto-style10 {
            height: 393px;
            width: 325px;
        }
        .auto-style11 {
            height: 393px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td class="auto-style3"></td>
        <td class="auto-style4"></td>
        <td class="auto-style6"></td>
        <td class="auto-style5"></td>
    </tr>
    <tr>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="lblfeedback" runat="server" Font-Bold="True" ForeColor="#006666" Text="Feedback"></asp:Label>
            :</td>
        <td class="auto-style7">
            <asp:TextBox ID="txtfeedback" runat="server" Height="50px" TextMode="MultiLine" Width="300px" class="form-control"></asp:TextBox>
        </td>
        <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtfeedback" ErrorMessage="*Enter your feedback here" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
    </tr>
    <tr>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style7">
            &nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style7">
            &nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnfeedbackpost" runat="server" OnClick="btnfeedbackpost_Click" Text="Post" cssclass="btn btn-primary" Width="130px"/>
            &nbsp;<asp:Button ID="btnfeedbackcancel" runat="server" OnClick="btnfeedbackcancel_Click" Text="Cancel" cssclass="btn btn-danger" Width="130px" CausesValidation="False"/>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style8"></td>
        <td class="auto-style9"></td>
        <td class="auto-style10"></td>
        <td class="auto-style11"></td>
    </tr>
    <tr>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style7">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>
