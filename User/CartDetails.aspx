<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="CartDetails.aspx.cs" Inherits="MusicalInstruments.User.WebForm9" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style3 {
            width: 395px;
            height: 26px;
        }
        .auto-style4 {
            height: 26px;
        }
        .auto-style6 {
            width: 147px;
        }
        .auto-style7 {
            width: 147px;
            height: 3px;
        }
        .auto-style9 {
            width: 256px;
        }
        .auto-style10 {
            height: 3px;
            width: 256px;
        }
        .auto-style11 {
            width: 147px;
            height: 27px;
        }
        .auto-style12 {
            width: 256px;
            height: 27px;
        }
        .auto-style13 {
            height: 27px;
        }
        .auto-style14 {
            width: 395px;
        }
        .auto-style18 {
            width: 36px;
        }
        .auto-style19 {
            width: 36px;
            height: 26px;
        }
        .auto-style20 {
            width: 147px;
            height: 38px;
        }
        .auto-style21 {
            width: 256px;
            height: 38px;
        }
        .auto-style22 {
            height: 38px;
        }
        .auto-style23 {
            height: 38px;
            width: 142px;
        }
        .auto-style25 {
            height: 30px;
            width: 142px;
        }
        .auto-style28 {
            width: 142px;
        }
        .auto-style29 {
            width: 147px;
            height: 31px;
        }
        .auto-style30 {
            height: 31px;
            width: 256px;
        }
        .auto-style31 {
            height: 31px;
            width: 142px;
        }
        .auto-style32 {
            height: 31px;
        }
        .auto-style33 {
            height: 38px;
            width: 271px;
        }
        .auto-style34 {
            height: 31px;
            width: 271px;
        }
        .auto-style35 {
            height: 30px;
            width: 271px;
        }
        .auto-style36 {
            width: 271px;
        }
        .auto-style42 {
            width: 142px;
            height: 25px;
        }
        .auto-style43 {
            width: 271px;
            height: 25px;
        }
        .auto-style44 {
            height: 3px;
        }
        .auto-style47 {
            height: 29px;
            width: 142px;
        }
        .auto-style48 {
            height: 29px;
            width: 271px;
        }
        .auto-style50 {
            height: 1px;
            width: 142px;
        }
        .auto-style51 {
            height: 1px;
            width: 271px;
        }
        .auto-style53 {
            width: 147px;
            height: 40px;
        }
        .auto-style54 {
            width: 256px;
            height: 40px;
        }
        .auto-style55 {
            height: 40px;
            width: 142px;
        }
        .auto-style56 {
            height: 40px;
            width: 271px;
        }
        .auto-style57 {
            height: 40px;
        }
        .auto-style58 {
            width: 147px;
            height: 25px;
        }
        .auto-style59 {
            width: 256px;
            height: 25px;
        }
        .auto-style60 {
            height: 25px;
        }
        .auto-style61 {
            width: 12px;
            height: 38px;
        }
        .auto-style62 {
            width: 12px;
            height: 31px;
        }
        .auto-style65 {
            width: 12px;
            height: 27px;
        }
        .auto-style66 {
            width: 12px;
            height: 40px;
        }
        .auto-style67 {
            width: 12px;
            height: 3px;
        }
        .auto-style68 {
            width: 12px;
            height: 25px;
        }
        .auto-style69 {
            width: 12px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style18">&nbsp;</td>
            <td class="auto-style14">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style18">&nbsp;</td>
            <td class="auto-style14">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style18">&nbsp;</td>
            <td class="auto-style14";>
                            <asp:Image ID="imginstrument1" runat="server" width="400px" Height="346px"/>
                      
                            <H4>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="lblname" runat="server" Font-Bold="True" ForeColor="#006666" ></asp:Label></H4>
                        </td>
            <td>
                <table class="auto-style1">
                    <tr>
                        <td class="auto-style61">
                            &nbsp;</td>
                        <td class="auto-style20">
                            &nbsp;</td>
                        <td class="auto-style21">
                            &nbsp;</td>
                        <td class="auto-style23">
                            &nbsp;</td>
                        <td class="auto-style33">
                            &nbsp;</td>
                        <td class="auto-style22">
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style62">
                            &nbsp;</td>
                        <td class="auto-style29">
                            &nbsp;</td>
                        <td class="auto-style30">
                            &nbsp;</td>
                        <td class="auto-style31">
                            &nbsp;</td>
                        <td class="auto-style34">
                            &nbsp;</td>
                        <td class="auto-style32">
                            </td>
                    </tr>
                    </table>
                <p>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Label ID="Label12" runat="server" Font-Bold="True" Font-Size="Medium" ForeColor="#006666" Text="Instrument Details"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Label ID="Label13" runat="server" Font-Bold="True" Font-Size="Medium" ForeColor="#006666" Text="Fill Your Cart Details"></asp:Label>
                </p>
                <table class="auto-style1">
                    <tr>
                        <td class="auto-style69">
                            &nbsp;</td>
                        <td class="auto-style6">
                            <asp:Label ID="Label2" runat="server" ForeColor="#006666" Text="Category" Font-Bold="True"></asp:Label>
                            &nbsp;</td>
                        <td class="auto-style9">
                            :
                            <asp:Label ID="lblcategory" runat="server"></asp:Label>
                        </td>
                        <td class="auto-style50">
                            <asp:Label ID="Label8" runat="server" ForeColor="#006666" Text="Quantity" Font-Bold="True"></asp:Label>
                            &nbsp;</td>
                        <td class="auto-style51">
                           
                            <asp:Button ID="btnquantityminus" runat="server" CausesValidation="False" OnClick="btnquantityminus_Click" Text="-" Width="30px" class="btn btn-outline-black decrease" />
                                 
                            &nbsp;<asp:TextBox ID="txtquandity" runat="server" Width="35px"  ></asp:TextBox>
                             
                            &nbsp;<asp:Button ID="btnquantityadd" runat="server" CausesValidation="False" OnClick="btnquantityadd_Click" Text="+" Width="30px" class="btn btn-outline-black increase"/>
                           
                                 <br />
                            <asp:Label ID="lblstockmsg" runat="server" ForeColor="Red"></asp:Label>
                           
                                 </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*Enter the quantity" ControlToValidate="txtquandity" ForeColor="Red"></asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtquandity" ErrorMessage="*Quantity was only numbers" ForeColor="Red" ValidationExpression="^[0-9]*$"></asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style65">
                            &nbsp;</td>
                        <td class="auto-style11">
                            <asp:Label ID="Label3" runat="server" ForeColor="#006666" Text="Brand" Font-Bold="True"></asp:Label>
                            &nbsp;</td>
                        <td class="auto-style12">
                            :
                            <asp:Label ID="lblbrand" runat="server"></asp:Label>
                        </td>
                        <td class="auto-style31">
                            <asp:Label ID="Label9" runat="server" ForeColor="#006666" Text="Delivery Address" Font-Bold="True"></asp:Label>
                            &nbsp;</td>
                        <td class="auto-style34">
                            <asp:TextBox ID="txtdelivertaddress" runat="server" TextMode="MultiLine" Width="250px" Height="50px" class="form-control"></asp:TextBox>
                        </td>
                        <td class="auto-style13">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*Enter Your Delivery Address" ControlToValidate="txtdelivertaddress" ForeColor="Red"></asp:RequiredFieldValidator>
                            </td>
                    </tr>
                    <tr>
                        <td class="auto-style69">
                            &nbsp;</td>
                        <td class="auto-style6">
                            <asp:Label ID="Label4" runat="server" ForeColor="#006666" Text="Price" Font-Bold="True"></asp:Label>
                            &nbsp;</td>
                        <td class="auto-style9">
                            :
                            <asp:Label ID="lblprice" runat="server"></asp:Label>
                        </td>
                        <td class="auto-style25">
                            <asp:Label ID="Label10" runat="server" ForeColor="#006666" Text="Pin Code" Font-Bold="True"></asp:Label>
                            &nbsp;</td>
                        <td class="auto-style35">
                            <asp:TextBox ID="txtpincode" runat="server" Width="250px" Height="30px" class="form-control"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="*Enter Your Pincode" ControlToValidate="txtpincode" ForeColor="Red"></asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtpincode" ErrorMessage="*Enter 6 digit pincode" ForeColor="Red" ValidationExpression="^\d{6}$"></asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style66">
                            &nbsp;</td>
                        <td class="auto-style53">
                            <asp:Label ID="Label5" runat="server" ForeColor="#006666" Text="Delivery Charge" Font-Bold="True"></asp:Label>
                            &nbsp;</td>
                        <td class="auto-style54">
                            : <asp:Label ID="lbl_deliverycharge" runat="server"></asp:Label>
                        </td>
                        <td class="auto-style55">
                            </td>
                        <td class="auto-style56">
                            </td>
                        <td class="auto-style57">
                            </td>
                    </tr>
                    <tr>
                        <td class="auto-style67">
                            &nbsp;</td>
                        <td class="auto-style7">
                            <asp:Label ID="Label7" runat="server" ForeColor="#006666" Text="Description" Font-Bold="True"></asp:Label>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; :</td>
                        <td class="auto-style10">
                           
                            &nbsp;
                           
                            <asp:Label ID="lbldes" runat="server"></asp:Label>
                           
                                 <br />
                        </td>
                        <td class="auto-style47">
                            </td>
                        <td class="auto-style48">
                            <asp:Button ID="btncartsave" runat="server" OnClick="btncartsave_Click" Text="Add to Cart" Width="140px" class="btn btn-primary" />
                            <asp:Button ID="btncartcancel" runat="server" OnClick="btncartcancel_Click" Text="Cancel" Width="120px" class="btn btn-danger" CausesValidation="False"/>
                            </td>
                        <td class="auto-style44">
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style68">
                            &nbsp;</td>
                        <td class="auto-style58">
                            <asp:Label ID="Label11" runat="server" ForeColor="#006666" Text="Current Stock" Font-Bold="True"></asp:Label>
                            &nbsp;</td>
                        <td class="auto-style59">
                            :
                            <asp:Label ID="lblcurrntstock" runat="server"></asp:Label>
                        </td>
                        <td class="auto-style42">
                            </td>
                        <td class="auto-style43">
                <asp:Label ID="lblcartmsg" runat="server" ForeColor="#009933"></asp:Label>
                        </td>
                        <td class="auto-style60">
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style69">
                            &nbsp;</td>
                        <td class="auto-style6">
                            &nbsp;</td>
                        <td class="auto-style9">
                            &nbsp;</td>
                        <td class="auto-style28">
                            <br />
                        </td>
                        <td class="auto-style36">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style69">&nbsp;</td>
                        <td class="auto-style6">&nbsp;</td>
                        <td class="auto-style9">
                            &nbsp;</td>
                        <td class="auto-style28">
                            &nbsp;</td>
                        <td class="auto-style36">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style69">&nbsp;</td>
                        <td class="auto-style6">&nbsp;</td>
                        <td class="auto-style9">
                            &nbsp;</td>
                        <td class="auto-style28">&nbsp;</td>
                        <td class="auto-style36">&nbsp;</td>
                        <td>&nbsp;</td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td class="auto-style19">&nbsp;</td>
            <td class="auto-style3"></td>
            <td class="auto-style4">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style18">&nbsp;</td>
            <td class="auto-style14">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
