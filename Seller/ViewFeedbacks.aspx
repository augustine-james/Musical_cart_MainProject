<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="ViewFeedbacks.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm14" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style3 {
        margin-left: 0px;
        margin-right: 0px;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:GridView ID="GridView1" runat="server" class="table table-striped" AutoGenerateColumns="False" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" CellPadding="2" CssClass="auto-style3" ForeColor="Black" GridLines="None" Width="1490px" EmptyDataText="No Feedbacks" AllowPaging="True" OnPageIndexChanging="GridView1_PageIndexChanging" PageSize="12">
        <AlternatingRowStyle BackColor="PaleGoldenrod" />
        <Columns>
            <asp:TemplateField HeaderText="User Photo">
                <ItemTemplate>
                    <img src="../Assests/Music/<%#Eval("user_photo")%>" width="100" height="75"/>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="user_name" HeaderText="User Name" />
            <asp:TemplateField HeaderText="Ins. Image">
                <ItemTemplate>
                    <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="100" height="75"/>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="instrument_name" HeaderText="Ins. Name" />
            <asp:BoundField DataField="brand_name" HeaderText="Brand" />
            <asp:BoundField DataField="feedback_content" HeaderText="Feedback" />
            <asp:BoundField DataField="feedback_date" HeaderText="Date" />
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
