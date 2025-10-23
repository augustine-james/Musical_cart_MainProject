<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="FeedbackEdit.aspx.cs" Inherits="MusicalInstruments.User.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
    <style type="text/css">
        .auto-style1 {
            width: 329px;
        }
        .auto-style2 {
            width: 496px;
        }
        .auto-style3 {
            width: 94px;
        }
        .auto-style4 {
            width: 496px;
            height: 461px;
        }
        .auto-style5 {
            width: 94px;
            height: 32px;
        }
        .auto-style6 {
            width: 329px;
            height: 461px;
        }
        .auto-style7 {
            height: 32px;
        }
        .auto-style8 {
            width: 94px;
            height: 461px;
        }
        .auto-style9 {
            height: 461px;
        }
    </style>
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style2"></td>
            <td class="auto-style3"></td>
            <td class="auto-style1"></td>
            <td class="auto-style5"></td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                <asp:Label ID="lblfeedback" runat="server" Font-Bold="True" ForeColor="#006666" Text="Feedback"></asp:Label>
            :</td>
            <td class="auto-style1">
                <asp:TextBox ID="txtfeedback" runat="server" Height="50px" TextMode="MultiLine" Width="300px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtfeedback" ErrorMessage="*Enter your feedback here" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnfeedbackpost" runat="server" OnClick="btnfeedbackpost_Click" Text="Post" cssclass="btn btn-primary" Width="130px"/>
            &nbsp;<asp:Button ID="btnfeedbackcancel" runat="server" OnClick="btnfeedbackcancel_Click" Text="Cancel" cssclass="btn btn-danger" Width="130px" CausesValidation="False"/>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4"></td>
            <td class="auto-style8"></td>
            <td class="auto-style6"></td>
            <td class="auto-style9"></td>
            <td class="auto-style9"></td>
        </tr>
        <tr>
            <td class="auto-style2"></td>
            <td class="auto-style3"></td>
            <td class="auto-style1"></td>
            <td class="auto-style7"></td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
