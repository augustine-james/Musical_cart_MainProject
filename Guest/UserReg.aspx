<%@ Page Title="" Language="C#" MasterPageFile="~/Guest/GuestMaster.Master" AutoEventWireup="true" CodeBehind="UserReg.aspx.cs" Inherits="MusicalInstruments.Guest.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <style type="text/css">
        .auto-style1 {
            width: 161px;
        }
        .auto-style2 {
            width: 271px;
        }
        .auto-style3 {
            width: 490px;
        }
    .auto-style4 {
        width: 490px;
        height: 7px;
    }
    .auto-style5 {
        width: 161px;
        height: 7px;
    }
    .auto-style6 {
        width: 271px;
        height: 7px;
    }
    .auto-style7 {
        height: 7px;
    }
        .auto-style8 {
            width: 490px;
            height: 49px;
        }
        .auto-style9 {
            width: 161px;
            height: 49px;
        }
        .auto-style10 {
            width: 271px;
            height: 49px;
        }
        .auto-style11 {
            height: 49px;
        }
    </style>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style8"></td>
            <td class="auto-style9">
            </td>
            <td class="auto-style10">
            </td>
            <td class="auto-style11">
            </td>
            <td class="auto-style11"></td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label1" runat="server" ForeColor="#006666" Text="Full Name" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:TextBox ID="txtusername" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtusername" ErrorMessage="*Please enter your name" style="color: red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txtusername" ErrorMessage="*Enter only alphabets" ForeColor="Red" ValidationExpression="^[a-zA-Z]+[ a-zA-Z-_]*$"></asp:RegularExpressionValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label2" runat="server" ForeColor="#006666" Text="Contact No." Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:TextBox ID="txtusercontact" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtusercontact" ErrorMessage="*Enter contact number" style="color: red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtusercontact" ErrorMessage="*Enter contact No. in Format" style="color: red;" ValidationExpression="^[0-9]{10}$"></asp:RegularExpressionValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label3" runat="server" ForeColor="#006666" Text="State" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:DropDownList ID="ddluserstate" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddluserstate_SelectedIndexChanged" Width="250px" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="valuserstate" runat="server" ControlToValidate="ddluserstate" ErrorMessage="*choose a state" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label4" runat="server" ForeColor="#006666" Text="District" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:DropDownList ID="ddluserdistrict" runat="server" Width="250px" AutoPostBack="True" OnSelectedIndexChanged="ddluserdistrict_SelectedIndexChanged" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="valuserdistrict" runat="server" ControlToValidate="ddluserdistrict" ErrorMessage="*Select district" InitialValue="--select--" style="color: red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label5" runat="server" ForeColor="#006666" Text="Place" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:DropDownList ID="ddluserplace" runat="server" Width="250px" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="valuserplace" runat="server" ControlToValidate="ddluserplace" ErrorMessage="*Select a place" style="color: red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label6" runat="server" ForeColor="#006666" Text="E-Mail" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:TextBox ID="txtuseremail" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtuseremail" ErrorMessage="*Enter Your E-mail" style="color: red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtuseremail" ErrorMessage="*Enter Email in Correct Format" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" style="color: red;"></asp:RegularExpressionValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label7" runat="server" ForeColor="#006666" Text="Password" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:TextBox ID="txtuserpassword" runat="server" TextMode="Password" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtuserpassword" ErrorMessage="*Enter Your Password" style="color: red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label8" runat="server" ForeColor="#006666" Text="Confirm Password" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:TextBox ID="txtuserconfirm" runat="server" TextMode="Password" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtuserconfirm" ErrorMessage="*Confirm your password" style="color: red"></asp:RequiredFieldValidator>
                <br />
                <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtuserpassword" ControlToValidate="txtuserconfirm" ErrorMessage="*Password Missmatch" style="color: red;"></asp:CompareValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label9" runat="server" ForeColor="#006666" Text="Gender" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:RadioButtonList ID="rbtnusergender" runat="server" RepeatDirection="Horizontal" Width="250px"  >
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>
                </asp:RadioButtonList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="rbtnusergender" ErrorMessage="*Choose your gender" style="color: red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">
                <asp:Label ID="Label10" runat="server" ForeColor="#006666" Text="Photo" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:FileUpload ID="flpuserphoto" runat="server" Width="250px" Height="30px" class="form-control"/>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="flpuserphoto" ErrorMessage="*Upload your photo" style="color: red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4"></td>
            <td class="auto-style5"></td>
            <td class="auto-style6">
            </td>
            <td class="auto-style7">
            </td>
            <td class="auto-style7"></td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">
                <asp:Button ID="btnsubmit" runat="server" Text="Submit" Width="120px" class="btn btn-primary" OnClick="btnsubmit_Click" />
                &nbsp;<asp:Button ID="btncancel" runat="server" Text="Cancel" Width="120px" class="btn btn-danger" OnClick="btncancel_Click" CausesValidation="False" />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
