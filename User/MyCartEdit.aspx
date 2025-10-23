<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="MyCartEdit.aspx.cs" Inherits="MusicalInstruments.User.WebForm11" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        .auto-style1 {
            width: 100%;
        }
        .auto-style6 {
            width: 138px;
        }
        .auto-style7 {
            width: 138px;
            height: 29px;
        }
        .auto-style8 {
            height: 29px;
        }
        .auto-style9 {
            width: 204px;
        }
        .auto-style10 {
            height: 29px;
            width: 204px;
        }
        .auto-style11 {
            width: 303px;
        }
        .auto-style12 {
            width: 303px;
            height: 29px;
        }
        .auto-style13 {
            width: 303px;
            height: 30px;
        }
        .auto-style14 {
            width: 138px;
            height: 30px;
        }
        .auto-style15 {
            width: 204px;
            height: 30px;
        }
        .auto-style16 {
            height: 30px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label1" runat="server" ForeColor="#006666" Text="Instrument Name" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:Label ID="lblname" runat="server"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label2" runat="server" ForeColor="#006666" Text="Category" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:Label ID="lblcategory" runat="server"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label3" runat="server" ForeColor="#006666" Text="Brand" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:Label ID="lblbrand" runat="server"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label4" runat="server" ForeColor="#006666" Text="Price" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:Label ID="lblprice" runat="server"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label5" runat="server" ForeColor="#006666" Text="Delivery Charge" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:Label ID="lbl_deliverycharge" runat="server"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label6" runat="server" ForeColor="#006666" Text="Image" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:Image ID="imginstrument1" runat="server" width="75" Height="75"/>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style13"></td>
            <td class="auto-style14">
                <asp:Label ID="Label7" runat="server" ForeColor="#006666" Text="Description" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style15">
                <asp:Label ID="lbldes" runat="server"></asp:Label>
            </td>
            <td class="auto-style16">
                </td>
        </tr>
        <tr>
            <td class="auto-style13">&nbsp;</td>
            <td class="auto-style14">
                <asp:Label ID="Label11" runat="server" ForeColor="#006666" Text="Current Stock" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style15">
                <asp:Label ID="lblcurrntstock" runat="server"></asp:Label>
            </td>
            <td class="auto-style16">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style13">&nbsp;</td>
            <td class="auto-style14">
                <asp:Label ID="Label12" runat="server" ForeColor="#006666" Text="Selected Quandity" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style15">
                <asp:Label ID="lblselqty" runat="server"></asp:Label>
            </td>
            <td class="auto-style16">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style12">&nbsp;</td>
            <td class="auto-style7">
                <asp:Label ID="Label8" runat="server" ForeColor="#006666" Text="Additional Quantity" Font-Bold="True"></asp:Label>
                <br />
            </td>
            <td class="auto-style10">
                <asp:Button ID="btneditminusquantity" runat="server" CausesValidation="False" OnClick="btneditminusquantity_Click" Text="-" Width="30px" class="btn btn-outline-black decrease"/>
&nbsp;
                <asp:TextBox ID="txteditquandity" runat="server" Width="35px"></asp:TextBox>
            &nbsp;
                <asp:Button ID="btneditaddquantity" runat="server" CausesValidation="False" OnClick="btneditaddquantity_Click" Text="+" Width="30px" class="btn btn-outline-black increase" />
                <br />
                <asp:Label ID="lblstockmsg" runat="server" ForeColor="Red"></asp:Label>
                <br />
            </td>
            <td class="auto-style8">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*Enter the quantity" ControlToValidate="txteditquandity" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txteditquandity" ErrorMessage="*Quantity was only numbers" ForeColor="Red" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label9" runat="server" ForeColor="#006666" Text="Delivery Address" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:TextBox ID="txteditdelivertaddress" runat="server" TextMode="MultiLine" Width="250px" Height="50px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*Enter Your Delivery Address" ForeColor="Red" ControlToValidate="txteditdelivertaddress"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label10" runat="server" ForeColor="#006666" Text="Pin Code" Font-Bold="True"></asp:Label>
            </td>
            <td class="auto-style9">
                <asp:TextBox ID="txteditpincode" runat="server" Width="250px"  Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="*Enter Your Pincode " ControlToValidate="txteditpincode" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txteditpincode" ErrorMessage="*Enter 6 digit pincode" ForeColor="Red" ValidationExpression="^\d{6}$"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style9">
                <asp:Button ID="btncarteditsave" runat="server" OnClick="btncartsave_Click" Text="Save" Width="100px"  class="btn btn-primary" />
                <asp:Button ID="btncarteditcancel" runat="server" OnClick="btncartcancel_Click" Text="Cancel" Width="100px" class="btn btn-danger" />
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style9">
                <asp:Label ID="lblcartedit" runat="server"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
