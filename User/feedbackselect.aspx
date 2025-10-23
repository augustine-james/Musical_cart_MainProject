<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="feedbackselect.aspx.cs" Inherits="MusicalInstruments.User.WebForm17" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:GridView ID="grdorders" runat="server" CssClass="table table-striped project-orders-table" AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" EmptyDataText="No Records" OnRowCommand="grdorders_RowCommand" AllowPaging="True" OnPageIndexChanging="grdorders_PageIndexChanging" PageSize="9">
    <AlternatingRowStyle BackColor="White" />
    <Columns>
        <asp:TemplateField HeaderText="Image">
            <ItemTemplate>
                <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="100" height="75"/>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:BoundField DataField="instrument_name" HeaderText="Instrument Name" />
        <asp:BoundField DataField="cart_totalamount" HeaderText="Amount" />
        <asp:BoundField DataField="instrument_description" HeaderText="Description" />
        <asp:BoundField DataField="delivery_status" HeaderText="Progress" />
        <asp:BoundField DataField="delivery_statusdate" HeaderText="Progress Date" />
        <asp:TemplateField HeaderText="Feedback">
            <ItemTemplate>
                <asp:Button ID="btnpostfeedback" runat="server" CommandArgument='<%# Eval("payment_id") %>' CommandName="feed" Text="Post" class="btn btn-secondary me-2"/>
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
    <EditRowStyle BackColor="#7C6F57" />
    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
    <RowStyle BackColor="#E3EAEB" />
    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
    <SortedAscendingCellStyle BackColor="#F8FAFA" />
    <SortedAscendingHeaderStyle BackColor="#246B61" />
    <SortedDescendingCellStyle BackColor="#D4DFE1" />
    <SortedDescendingHeaderStyle BackColor="#15524A" />
</asp:GridView>
</asp:Content>
