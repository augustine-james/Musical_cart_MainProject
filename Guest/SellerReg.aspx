<%@ Page Title="" Language="C#" MasterPageFile="~/Guest/GuestMaster.Master" AutoEventWireup="true" CodeBehind="SellerReg.aspx.cs" Inherits="MusicalInstruments.Guest.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 174px;
        }
        .auto-style4 {
            width: 174px;
            height: 29px;
        }
        .auto-style6 {
            height: 29px;
        }
        .auto-style9 {
        width: 235px;
    }
    .auto-style10 {
        width: 235px;
        height: 29px;
    }
    .auto-style11 {
            width: 489px;
        }
    .auto-style12 {
        width: 489px;
        height: 29px;
    }
    .auto-style17 {
        width: 489px;
        height: 58px;
    }
    .auto-style18 {
        width: 174px;
        height: 58px;
    }
    .auto-style19 {
        width: 235px;
        height: 58px;
    }
    .auto-style20 {
        height: 58px;
    }
        .auto-style21 {
            width: 489px;
            height: 50px;
        }
        .auto-style22 {
            width: 174px;
            height: 50px;
        }
        .auto-style23 {
            width: 235px;
            height: 50px;
        }
        .auto-style24 {
            height: 50px;
        }
        .auto-style25 {
            width: 489px;
            height: 31px;
        }
        .auto-style26 {
            width: 174px;
            height: 31px;
        }
        .auto-style27 {
            width: 235px;
            height: 31px;
        }
        .auto-style28 {
            height: 31px;
        }
        .auto-style29 {
            width: 489px;
            height: 45px;
        }
        .auto-style30 {
            width: 174px;
            height: 45px;
        }
        .auto-style31 {
            width: 235px;
            height: 45px;
        }
        .auto-style32 {
            height: 45px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style25"></td>
            
            <td class="auto-style26" >
            </td>
            <td class="auto-style27">
            </td>
            <td class="auto-style28">
            </td>
        </tr>
        
        <tr>
            <td class="auto-style11">&nbsp;</td>
            
            <td class="auto-style2" >
                <asp:Label ID="Label1" runat="server" ForeColor="#006666" Text="Name" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:TextBox ID="txtsellername" runat="server" Width="250px" Height="30px" class="form-control" ></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="valsellername" runat="server" ControlToValidate="txtsellername" ErrorMessage="*Enter Your Name" style="color: red;"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="valsellername2" runat="server" ControlToValidate="txtsellername" ErrorMessage="*Enter Only Alphabets" ForeColor="Red" ValidationExpression="^[a-zA-Z]+[ a-zA-Z-_]*$"></asp:RegularExpressionValidator>
            </td>
        </tr>
        
        <tr>
            <td class="auto-style17"></td>
            <td class="auto-style18">
                <asp:Label ID="Label2" runat="server" ForeColor="#006666" Text="Contact No." Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style19">
                <asp:TextBox ID="txtsellercontact" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style20">
                <asp:RequiredFieldValidator ID="valsellercontact" runat="server" ControlToValidate="txtsellercontact" ErrorMessage="*Enter Contact no." style="color: red;"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="valsellercontact2" runat="server" ControlToValidate="txtsellercontact" ErrorMessage="*Enter contact no. in format" ValidationExpression="^[0-9]{10}$" style="color: red;"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label3" runat="server" ForeColor="#006666" Text="State " Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:DropDownList ID="ddlsellerstate" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlsellerstate_SelectedIndexChanged" Width="250px" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="valsellerstate" runat="server" ControlToValidate="ddlsellerstate" ErrorMessage="*choose a state" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style12">&nbsp;</td>
            <td class="auto-style4">
                <asp:Label ID="Label4" runat="server" ForeColor="#006666" Text="District " Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style10">
                <asp:DropDownList ID="ddlsellerdistrict" runat="server" Width="250px" AutoPostBack="True" OnSelectedIndexChanged="ddlsellerdistrict_SelectedIndexChanged" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td class="auto-style6">
                <asp:RequiredFieldValidator ID="valsellerdistrict" runat="server" ControlToValidate="ddlsellerdistrict" ErrorMessage="*Choose a district" InitialValue="--select--" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label5" runat="server" ForeColor="#006666" Text="Place " Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:DropDownList ID="ddlsellerplace" runat="server" Width="250px" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="valsellerplace" runat="server" ControlToValidate="ddlsellerplace" ErrorMessage="*Choose a place" style="color: red;" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label6" runat="server" ForeColor="#006666" Text="E-Mail" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:TextBox ID="txtselleremail" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtselleremail" ErrorMessage="*Enter Your Email" style="color: red;"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtselleremail" ErrorMessage="*Enter Email in Format" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" style="color: red;"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label7" runat="server" ForeColor="#006666" Text="Password" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:TextBox ID="txtsellerpwd" runat="server" TextMode="Password" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtsellerpwd" ErrorMessage="*Enter Your Password" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label8" runat="server" ForeColor="#006666" Text="Confirm Password" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:TextBox ID="txtsellerconpassword" runat="server" TextMode="Password" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtsellerconpassword" ErrorMessage="*Confirm Your Password" style="color: red;"></asp:RequiredFieldValidator>
                <br />
                <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtsellerpwd" ControlToValidate="txtsellerconpassword" ErrorMessage="*Password Missmatch" style="color: red;"></asp:CompareValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style29"></td>
            <td class="auto-style30">
                <asp:Label ID="Label9" runat="server" ForeColor="#006666" Text="Photo" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style31">
                <asp:FileUpload ID="flpsellerphoto" runat="server" Width="250px" Height="30px" class="form-control"/>
            </td>
            <td class="auto-style32">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="flpsellerphoto" ErrorMessage="*Upload your photo" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style21"></td>
            <td class="auto-style22">
                <asp:Label ID="Label10" runat="server" ForeColor="#006666" Text="Proof of Organization" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style23">
                <asp:FileUpload ID="flpsellerproof1" runat="server" Width="250px" Height="30px" class="form-control"/>
            </td>
            <td class="auto-style24">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="flpsellerproof1" ErrorMessage="*Upload Organizations Proof" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label11" runat="server" ForeColor="#006666" Text="Proof of Identity" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:FileUpload ID="flpsellerproof2" runat="server" Width="250px" Height="30px" class="form-control"/>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="flpsellerproof2" ErrorMessage="*Upload Identity Proof" style="color: red;"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style21"></td>
            <td class="auto-style22">
                <asp:Label ID="Label12" runat="server" Font-Bold="True" ForeColor="#006666" Text="Account No."></asp:Label>
            </td>
            <td class="auto-style23">
                <asp:TextBox ID="txtaccno" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style24">
                 
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtaccno" ErrorMessage="*" ForeColor="#FF3300"></asp:RequiredFieldValidator>
                 <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
                    ControlToValidate="txtaccno" ErrorMessage="Card not valid (16 Digits required)" 
                    ValidationExpression="^[0-9]{16}$" ForeColor="Red"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style9">
                <asp:Button ID="btnsellerreg" runat="server" OnClick="btnsellerreg_Click" Text="Register" Width="120px" class="btn btn-primary"/>
                &nbsp;<asp:Button ID="btnsellercancel" runat="server" OnClick="btnsellercancel_Click" Text="Cancel" Width="110px" CausesValidation="False" class="btn btn-danger"/>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style9">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
