<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AcceptedSellers.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm10" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 100%;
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
                <asp:GridView ID="grdseller" runat="server" CssClass="table table-striped project-orders-table"  AutoGenerateColumns="False" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" OnRowCommand="grdseller_RowCommand" EmptyDataText="No Records Found!!" style="margin-right: 0px" Width="1161px" AllowPaging="True" PageSize="9" >
                    <Columns>
                        <asp:TemplateField HeaderText=" Photo">
                            <ItemTemplate>
                               <img src="../Assests/Music/<%#Eval("seller_photo")%>" width="75" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="seller_name" HeaderText=" Name" />
                        <asp:BoundField DataField="seller_contact" HeaderText="Contact no." />
                        <asp:BoundField DataField="seller_email" HeaderText=" E-Mail" />
                        <asp:BoundField DataField="place_name" HeaderText="Place" />
                        <asp:TemplateField HeaderText="Proof of Org.">
                            <ItemTemplate>
                                <img src="../Assests/Music/<%#Eval("seller_proof1")%>" width="115" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Proof for ID">
                            <ItemTemplate>
                               <img src="../Assests/Music/<%#Eval("seller_proof2")%>" width="75" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="seller_date" HeaderText="Reg. Date" />
                        <asp:TemplateField HeaderText="Reject">
                            <ItemTemplate>
                                <asp:Button ID="btnsellerreject" runat="server" CommandArgument='<%# Eval("seller_id") %>' CommandName="rej" Text="Reject" ControlStyle-CssClass="btn btn-danger btn-sm btn-icon-text typcn typcn-delete-outline btn-icon-append "/>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <FooterStyle BackColor="White" ForeColor="#000066" />
                    <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                    <RowStyle ForeColor="#000066" />
                    <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F1F1F1" />
                    <SortedAscendingHeaderStyle BackColor="#007DBB" />
                    <SortedDescendingCellStyle BackColor="#CAC9C9" />
                    <SortedDescendingHeaderStyle BackColor="#00547E" />
                </asp:GridView>
            </td>
            <td></td>
    </tr>
</table>
</asp:Content>
