<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="InstrumentReg.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
    <style type="text/css">
    .auto-style3 {
        width: 300px;
    }
    .auto-style4 {
        width: 263px;
    }
    .auto-style5 {
        width: 201px;
    }
    .auto-style6 {
        width: 297px;
    }
    .auto-style7 {
        width: 192px;
    }
    .auto-style8 {
        width: 300px;
        height: 45px;
    }
    .auto-style9 {
        width: 192px;
        height: 45px;
    }
    .auto-style10 {
        width: 297px;
        height: 45px;
    }
    .auto-style11 {
        width: 201px;
        height: 45px;
    }
    .auto-style12 {
        width: 263px;
        height: 45px;
    }
    .auto-style13 {
        width: 300px;
        height: 54px;
    }
    .auto-style14 {
        width: 192px;
        height: 54px;
    }
    .auto-style15 {
        width: 297px;
        height: 54px;
    }
    .auto-style16 {
        width: 201px;
        height: 54px;
    }
    .auto-style17 {
        width: 263px;
        height: 54px;
    }
    .auto-style18 {
        width: 300px;
        height: 70px;
    }
    .auto-style19 {
        width: 192px;
        height: 70px;
    }
    .auto-style20 {
        width: 297px;
        height: 70px;
    }
    .auto-style21 {
        width: 201px;
        height: 70px;
    }
    .auto-style22 {
        width: 263px;
        height: 70px;
    }
    .auto-style23 {
        width: 300px;
        height: 41px;
    }
    .auto-style24 {
        width: 192px;
        height: 41px;
    }
    .auto-style25 {
        width: 297px;
        height: 41px;
    }
    .auto-style26 {
        width: 201px;
        height: 41px;
    }
    .auto-style27 {
        width: 263px;
        height: 41px;
    }
</style>
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style39">
        <tr>
            <td class="auto-style3"></td>
            <td class="auto-style7">
            </td>
            <td class="auto-style6">
            </td>
            <td class="auto-style5">
            </td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style7">
                <asp:Label ID="Label1" runat="server" ForeColor="Black" Text="Instrument Name" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style6">
                <asp:TextBox ID="txtinstrumentname" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style5">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtinstrumentname" ErrorMessage="*Enter Instrument Name" style="color: red" ></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtinstrumentname" ErrorMessage="*Enter Only Alphabets" ForeColor="Red" ValidationExpression="^[a-zA-Z]+[ a-zA-Z-_]*$"></asp:RegularExpressionValidator>
            </td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style23"></td>
            <td class="auto-style24">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="Choose Category"></asp:Label>
            </td>
            <td class="auto-style25">
                <asp:DropDownList ID="ddlcategory" runat="server" Width="270px" Height="35px" class="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlcategory_SelectedIndexChanged">
                </asp:DropDownList>
            </td>
            <td class="auto-style26">
                <asp:RequiredFieldValidator ID="valcategory" runat="server" ControlToValidate="ddlcategory" ErrorMessage="*Choose a Category" InitialValue="--select--" style="color: red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style27">
                </td>
        </tr>
        <tr>
            <td class="auto-style3"></td>
            <td class="auto-style7">
                <asp:Label ID="Label3" runat="server" Font-Bold="True" ForeColor="Black" Text="Choose Brand"></asp:Label>
            </td>
            <td class="auto-style6">
                <asp:DropDownList ID="ddlbrand" runat="server" Width="270px" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td class="auto-style5">
                <asp:RequiredFieldValidator ID="valbrand" runat="server"  ControlToValidate="ddlbrand" ErrorMessage="*Choose a Brand" style="color: red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3"></td>
            <td class="auto-style7">
                <asp:Label ID="Label4" runat="server" Font-Bold="True" ForeColor="Black" Text="Current Stock"></asp:Label>
            </td>
            <td class="auto-style6">
                <asp:TextBox ID="txtcurrentstock" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style5">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txtcurrentstock" ErrorMessage="*Please enter your stock" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtcurrentstock" ErrorMessage="*Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
            </td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3"></td>
            <td class="auto-style7">
                <asp:Label ID="Label5" runat="server" Font-Bold="True" ForeColor="Black" Text="Instrument Price"></asp:Label>
            </td>
            <td class="auto-style6">
                <asp:TextBox ID="txtinstrumentprice" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style5">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtinstrumentprice" ErrorMessage="*Enter the price" style="color: red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txtinstrumentprice" ErrorMessage="*Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
            </td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style8"></td>
            <td class="auto-style9">
                <asp:Label ID="Label6" runat="server" Font-Bold="True" ForeColor="Black" Text="Delivery Charge"></asp:Label>
            </td>
            <td class="auto-style10">
                <asp:TextBox ID="txt_deliverycharge" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style11">
                <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ControlToValidate="txt_deliverycharge" ErrorMessage="*Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
                </td>
            <td class="auto-style12">
                </td>
        </tr>
        <tr>
            <td class="auto-style13"></td>
            <td class="auto-style14">
                <asp:Label ID="Label7" runat="server" Font-Bold="True" ForeColor="Black" Text="Instrument Image"></asp:Label>
            </td>
            <td class="auto-style15">
                <asp:FileUpload ID="flpinstrumentimg1" runat="server" Width="270px" Height="40px" class="form-control"/>
            </td>
            <td class="auto-style16">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="flpinstrumentimg1" ErrorMessage="*Upload Instrument Image" style="color: red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style17">
                </td>
        </tr>
        <tr>
            <td class="auto-style18"></td>
            <td class="auto-style19">
                <asp:Label ID="Label8" runat="server" Font-Bold="True" ForeColor="Black" Text="Instrument Description"></asp:Label>
            </td>
            <td class="auto-style20">
                <asp:TextBox ID="txtinstrumentdes" runat="server" TextMode="MultiLine" Width="270px" Height="50px" class="form-control"></asp:TextBox>
            </td>
            <td class="auto-style21">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtinstrumentdes" ErrorMessage="*Enter the description" style="color: red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style22">
                </td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style6">
                <asp:Button ID="btninstrumentsave" runat="server" OnClick="btninstrumentsave_Click" Text="Save" Width="130px" class="btn btn-primary"/>
                <asp:Button ID="btninstrumentcancel" runat="server" OnClick="btninstrumentcancel_Click" Text="Cancel" Width="130px" CausesValidation="False" class="btn btn-danger"/>
            </td>
            <td class="auto-style5">
                &nbsp;</td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
        </tr>
    </table>
</asp:Content>
