<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="AddStock.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 236px;
        }
        .auto-style3 {
            width: 336px;
        }
        .auto-style4 {
            width: 346px;
            height: 42px;
        }
        .auto-style5 {
            width: 270px;
            height: 42px;
        }
        .auto-style6 {
            height: 42px;
        }
        .auto-style7 {
            width: 346px;
            height: 40px;
        }
        .auto-style8 {
            width: 270px;
            height: 40px;
        }
        .auto-style9 {
            height: 40px;
        }
        .auto-style10 {
            width: 149px;
            height: 40px;
        }
        .auto-style11 {
            width: 149px;
        }
        .auto-style12 {
            width: 149px;
            height: 42px;
        }
        .auto-style13 {
        width: 270px;
    }
        .auto-style14 {
            width: 346px;
            height: 48px;
        }
        .auto-style15 {
            width: 149px;
            height: 48px;
        }
        .auto-style16 {
            width: 270px;
            height: 48px;
        }
        .auto-style17 {
            height: 48px;
        }
        .auto-style18 {
            width: 346px;
            height: 35px;
        }
        .auto-style19 {
            width: 149px;
            height: 35px;
        }
        .auto-style20 {
            width: 270px;
            height: 35px;
        }
        .auto-style21 {
            height: 35px;
        }
        .auto-style22 {
            width: 346px;
            height: 10px;
        }
        .auto-style23 {
            width: 149px;
            height: 10px;
        }
        .auto-style24 {
            width: 270px;
            height: 10px;
        }
        .auto-style25 {
            height: 10px;
        }
    .auto-style26 {
        width: 1116px;
    }
    .auto-style27 {
            width: 346px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style26">
        <tr>
            <td class="auto-style7"></td>
            <td class="auto-style10"></td>
            <td class="auto-style8">
            </td>
            <td class="auto-style9"></td>
        </tr>
        <tr>
            <td class="auto-style18"></td>
            <td class="auto-style19">
                <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Black" Text="Select Category"></asp:Label>
            </td>
            <td class="auto-style20">
                <asp:DropDownList ID="ddlcategory" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlcategory_SelectedIndexChanged" Width="270px" Height="35px" class="form-control"> 
                </asp:DropDownList>
            </td>
            <td class="auto-style21"><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlcategory" ErrorMessage="*choose a category" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style27">&nbsp;</td>
            <td class="auto-style11">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="Select Brand"></asp:Label>
            </td>
            <td class="auto-style13">
                <asp:DropDownList ID="ddlbrand" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlbrand_SelectedIndexChanged" Width="270px" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="ddlbrand" ErrorMessage="*choose a brand" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style4"></td>
            <td class="auto-style12">
                <asp:Label ID="Label3" runat="server" Font-Bold="True" ForeColor="Black" Text="Select instrument" ></asp:Label>
            </td>
            <td class="auto-style5">
                <asp:DropDownList ID="ddlinstrument" runat="server" Width="270px" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td class="auto-style6">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="ddlinstrument" ErrorMessage="*choose a instrument" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style27">&nbsp;</td>
            <td class="auto-style11">
                <asp:Label ID="Label4" runat="server" Font-Bold="True" ForeColor="Black" Text="Add stock"></asp:Label>
            </td>
            <td class="auto-style13">
                <asp:TextBox ID="txtaddstock" runat="server" Width="270px" Height="30px" class="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtaddstock" ErrorMessage="*enter your stock" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style22"></td>
            <td class="auto-style23">
            </td>
            <td class="auto-style24">
                <asp:Label ID="Label6" runat="server" Font-Bold="True" ForeColor="#FF9900" Text="Remove stock put a minus value here"></asp:Label>
            </td>
            <td class="auto-style25"></td>
        </tr>
        <tr>
            <td class="auto-style14"></td>
            <td class="auto-style15">
                &nbsp;</td>
            <td class="auto-style16">
                <asp:Button ID="btnadd" runat="server" OnClick="btnadd_Click" Text="Add" Width="130px" cssclass="btn btn-primary"/>
                <asp:Button ID="btncancel" runat="server" OnClick="btncancel_Click" Text="Cancel" Width="130px" CausesValidation="False" cssclass="btn btn-danger"/>
            </td>
            <td class="auto-style17">
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style27">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style13">
                &nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style27">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style13">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        </table>
                <asp:GridView ID="grdaddstock" runat="server" class="table table-striped" AutoGenerateColumns="False" OnRowCommand="grdaddstock_RowCommand" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" CellPadding="2" ForeColor="Black" GridLines="None" Width="1268px" AllowPaging="True">
                    <AlternatingRowStyle BackColor="PaleGoldenrod" />
                    <Columns>
                        <asp:TemplateField HeaderText="Image">
                            <ItemTemplate>
                               <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="100" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="instrument_name" HeaderText="Instrument Name" />
                        <asp:BoundField DataField="category_name" HeaderText="Category" />
                        <asp:BoundField DataField="brand_name" HeaderText="Brand" />
                        <asp:BoundField DataField="instrument_stock" HeaderText="Current Stock" />
                        <asp:BoundField DataField="stock_quandity" HeaderText="Added Stock" />
                        <asp:BoundField DataField="stock_date" HeaderText="Stock Date" />
                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button ID="btnstockdelete" runat="server" CommandArgument='<%# Eval("stock_id") %>' CommandName="del" Text="Delete" CausesValidation="False" cssclass="btn btn-danger"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <FooterStyle BackColor="Tan" />
                    <HeaderStyle BackColor="Tan" Font-Bold="True" />
                    <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
                    <SortedAscendingCellStyle BackColor="#FAFAE7" />
                    <SortedAscendingHeaderStyle BackColor="#DAC09E" />
                    <SortedDescendingCellStyle BackColor="#E1DB9C" />
                    <SortedDescendingHeaderStyle BackColor="#C2A47B" />
                </asp:GridView>
            <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
