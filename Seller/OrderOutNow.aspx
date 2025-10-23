<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="OrderOutNow.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm12" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            margin-right: 0px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:GridView ID="grdouted" class="table table-striped" runat="server" AutoGenerateColumns="False"  EmptyDataText="No Shipped Orders" OnRowCommand="grdouted_RowCommand" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" CellPadding="2" ForeColor="Black" GridLines="None" AllowPaging="True" OnPageIndexChanging="grdouted_PageIndexChanging" PageSize="12" CssClass="auto-style1" Width="1243px"  >
        <AlternatingRowStyle BackColor="PaleGoldenrod" />
        <Columns>
            <asp:TemplateField HeaderText="User Photo">
                <ItemTemplate>
                    <img src="../Assests/Music/<%#Eval("user_photo")%>" width="100" height="75"/>
                    <br />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="user_name" HeaderText="User Name" />
            <asp:TemplateField HeaderText="Ins. Image">
                <ItemTemplate>
                    <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="100" height="75"/>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="instrument_name" HeaderText="Ins. Name" />
            <asp:BoundField DataField="category_name" HeaderText="Category" />
            <asp:BoundField DataField="brand_name" HeaderText="Brand" />
            <asp:BoundField DataField="cart_quantity" HeaderText="Quandity" />
            <asp:BoundField DataField="cart_totalamount" HeaderText="Amount" />
            <asp:BoundField HeaderText="Del. Address" DataField="cart_deliveryaddress" />
            <asp:BoundField DataField="cart_pincode" HeaderText="Pincode" />
            <asp:BoundField DataField="transactionid" HeaderText="Transaction ID" />
            <asp:BoundField DataField="delivery_status" HeaderText="Progress" />
            <asp:TemplateField HeaderText="Delivered">
                <ItemTemplate>
                    <asp:Button ID="btndeliverd" cssclass="btn btn-primary" runat="server" CommandArgument='<%# Eval("payment_id") %>' CommandName="deli" Text="Delivered"  />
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
</asp:Content>
