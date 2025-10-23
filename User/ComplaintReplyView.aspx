<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="ComplaintReplyView.aspx.cs" Inherits="MusicalInstruments.User.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 164px;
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
                <asp:GridView ID="grdcomplaints" runat="server" AutoGenerateColumns="False" CssClass="table table-striped project-orders-table" CellPadding="4" EmptyDataText="No Records Found!!" ForeColor="#333333" GridLines="None" AllowPaging="True" OnPageIndexChanging="grdcomplaints_PageIndexChanging" PageSize="9"  >
                    <AlternatingRowStyle BackColor="White" />
                    <Columns>
                        <asp:BoundField DataField="complaint_title" HeaderText="Complaint Title" />
                        <asp:BoundField DataField="complaint_description" HeaderText="Complaint Description" />
                        <asp:BoundField DataField="complaint_date" HeaderText="Complainted Date" />
                        <asp:BoundField DataField="complaint_reply" HeaderText="Replyed Solution" />
                        <asp:BoundField DataField="complaint_replydate" HeaderText="Replied Date" />
                    </Columns>
                    <EditRowStyle BackColor="#7C6F57" />
                    <FooterStyle BackColor="#1C5E55" ForeColor="White" Font-Bold="True" />
                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="#E3EAEB" />
                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                    <SortedAscendingCellStyle BackColor="#F8FAFA" />
                    <SortedAscendingHeaderStyle BackColor="#246B61" />
                    <SortedDescendingCellStyle BackColor="#D4DFE1" />
                    <SortedDescendingHeaderStyle BackColor="#15524A" />
                </asp:GridView>
            </td>
        </tr>
    </table>
</asp:Content>
