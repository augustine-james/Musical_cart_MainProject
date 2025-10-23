<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="MyCartView.aspx.cs" Inherits="MusicalInstruments.User.WebForm10" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 89px;
        }
        .auto-style3 {
            width: 89px;
            height: 26px;
        }
        .auto-style4 {
            height: 26px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:GridView ID="grdcartview" runat="server" CssClass="table table-striped project-orders-table" AutoGenerateColumns="False" OnSelectedIndexChanged="grdcartview_SelectedIndexChanged" CellPadding="4" EmptyDataText="No Records Founds" OnRowCommand="grdcartview_RowCommand" GridLines="Horizontal" BackColor="White" BorderColor="#336666" BorderStyle="Double" BorderWidth="3px" AllowPaging="True" OnPageIndexChanging="grdcartview_PageIndexChanging" PageSize="12" >
        <Columns>
            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="100" height="75"/>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="instrument_name" HeaderText="Instrument Name" />
            <asp:BoundField DataField="instrument_stock" HeaderText="Current Stock" />
            <asp:BoundField DataField="instrument_price" HeaderText="Price" />
            <asp:BoundField DataField="delivery_charge" HeaderText="Del. Charge" />
            <asp:BoundField DataField="cart_quantity" HeaderText="Quantity" />
            <asp:BoundField DataField="cart_totalamount" HeaderText="Total Amount" />
            <asp:BoundField DataField="cart_deliveryaddress" HeaderText="Del. Address" />
            <asp:BoundField DataField="cart_pincode" HeaderText="Pincode" />
            <asp:TemplateField HeaderText="Edit">
                <ItemTemplate>
                    <asp:Button ID="btncartedit" runat="server" Text="Edit" CommandArgument='<%# Eval("cart_id") %>' CommandName="ed" class="btn btn-primary"/>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Remove">
                <ItemTemplate>
                    <asp:Button ID="btncartremove" runat="server" CommandArgument='<%# Eval("cart_id") %>' CommandName="rem" Text="Remove" class="btn btn-danger"/>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Payment">
                <ItemTemplate>
                    <asp:Button ID="btnpayment" runat="server" CommandArgument='<%# Eval("cart_id") %>' CommandName="pay" Text="Pay Now" class="btn btn-secondary me-2"/>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
        <FooterStyle BackColor="White" ForeColor="#333333" />
        <HeaderStyle BackColor="#336666" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#336666" ForeColor="White" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#333333" />
        <SelectedRowStyle BackColor="#339966" Font-Bold="True" ForeColor="White" />
        <SortedAscendingCellStyle BackColor="#F7F7F7" />
        <SortedAscendingHeaderStyle BackColor="#487575" />
        <SortedDescendingCellStyle BackColor="#E5E5E5" />
        <SortedDescendingHeaderStyle BackColor="#275353" />
    </asp:GridView>
            </td>
        </tr>
        <tr>
            <td class="auto-style4"></td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
