<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="InstrumentsEdit.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        .auto-style2 {
        width: 716px;
    }
        .auto-style5 {
            width: 207px;
        }
        .auto-style7 {
            width: 716px;
            height: 43px;
        }
        .auto-style8 {
            width: 207px;
            height: 43px;
        }
        .auto-style10 {
            width: 716px;
            height: 38px;
        }
        .auto-style11 {
            width: 207px;
            height: 38px;
        }
        .auto-style22 {
            width: 346px;
            height: 43px;
        }
        .auto-style23 {
            width: 346px;
            height: 38px;
        }
        .auto-style27 {
            width: 346px;
        }
        .auto-style28 {
        width: 716px;
        height: 45px;
    }
        .auto-style29 {
        width: 346px;
        height: 45px;
    }
        .auto-style30 {
            width: 207px;
            height: 45px;
        }
        .auto-style32 {
            width: 716px;
            height: 77px;
        }
        .auto-style33 {
            width: 346px;
            height: 77px;
        }
        .auto-style34 {
            width: 207px;
            height: 77px;
        }
        .auto-style36 {
            width: 716px;
            height: 63px;
        }
        .auto-style37 {
            width: 346px;
            height: 63px;
        }
        .auto-style38 {
            width: 207px;
            height: 63px;
        }
        .auto-style44 {
        width: 288px;
    }
    .auto-style45 {
        width: 288px;
        height: 63px;
    }
    .auto-style46 {
        width: 288px;
        height: 43px;
    }
    .auto-style47 {
        width: 288px;
        height: 38px;
    }
    .auto-style48 {
        width: 288px;
        height: 45px;
    }
    .auto-style49 {
        width: 288px;
        height: 77px;
    }
    .auto-style50 {
        width: 1067px;
    }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style50">
        <tr>
            <td class="auto-style36"></td>
            <td class="auto-style37">
            </td>
            <td class="auto-style38">
            </td>
            <td class="auto-style45">
            </td>
        </tr>
        <tr>
            <td class="auto-style7"></td>
            <td class="auto-style22">
                <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Black" Text="Instrument Name"></asp:Label>
            </td>
            <td class="auto-style8">
                <asp:TextBox ID="txteditinstrament" runat="server" Width="270px"  Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style46">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txteditinstrament" ErrorMessage="*Enter instrument name" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txteditinstrament" ErrorMessage="*Enter Only Alphabets" ForeColor="Red" ValidationExpression="^[a-zA-Z]+[ a-zA-Z-_]*$"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style10"></td>
            <td class="auto-style23">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="Instrument Price"></asp:Label>
            </td>
            <td class="auto-style11">
                <asp:TextBox ID="txteditinstrumentprice" runat="server" Width="270px"  Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style47">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txteditinstrumentprice" ErrorMessage="*Enter instrument price" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txteditinstrumentprice" ErrorMessage="*Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style28"></td>
            <td class="auto-style29">
                <asp:Label ID="Label3" runat="server" Font-Bold="True" ForeColor="Black" Text="Delivery Charge"></asp:Label>
            </td>
            <td class="auto-style30">
                <asp:TextBox ID="txt_editdeliverycharge" runat="server" Width="270px"  Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style48">
                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txt_editdeliverycharge" ErrorMessage="*Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
                </td>
        </tr>
        <tr>
            <td class="auto-style28"></td>
            <td class="auto-style29">
                <asp:Label ID="Label4" runat="server" Font-Bold="True" ForeColor="Black" Text="Instrument Image"></asp:Label>
            </td>
            <td class="auto-style30">
                <asp:FileUpload ID="flpeditinstrumentimg1" runat="server" Width="270px"  Height="40px" class="form-control"/>
            </td>
            <td class="auto-style48">
                </td>
        </tr>
        <tr>
            <td class="auto-style32"></td>
            <td class="auto-style33">
                <asp:Label ID="Label5" runat="server" Font-Bold="True" ForeColor="Black" Text="Instrument Description"></asp:Label>
            </td>
            <td class="auto-style34">
                <asp:TextBox ID="txteditinstrumentdes" runat="server" TextMode="MultiLine" Width="270px"  Height="60px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style49">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txteditinstrumentdes" ErrorMessage="*Enter instrument description" ForeColor="#CC0000"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style27">&nbsp;</td>
            <td class="auto-style5">
                <asp:Button ID="btninstrumentupdate" runat="server" OnClick="btninstrumentsave_Click" Text="Update" Width="130px" cssclass="btn btn-primary"/>
                <asp:Button ID="btninstrumentcancel" runat="server" OnClick="btninstrumentcancel_Click" Text="Cancel" Width="130px" CausesValidation="False" cssclass="btn btn-danger"/>
            </td>
            <td class="auto-style44">
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
