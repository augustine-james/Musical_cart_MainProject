<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="SellerView.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm9" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 227px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



    <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">
                <asp:GridView ID="grdseller" runat="server" AutoGenerateColumns="False" CssClass="table table-striped project-orders-table" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" OnRowCommand="grdseller_RowCommand" EmptyDataText="No Records Found!!" AllowPaging="True" OnPageIndexChanging="grdseller_PageIndexChanging" PageSize="9">
                    <Columns>
                        <asp:TemplateField HeaderText="Sl No">
                            <ItemTemplate>
                                 <%# Container.DataItemIndex+1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate>
                               <img src="../Assests/Music/<%#Eval("seller_photo")%>" width="75" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="seller_name" HeaderText="Name" />
                        <asp:BoundField DataField="seller_contact" HeaderText="Contact no." />
                        <asp:BoundField DataField="seller_email" HeaderText="E-Mail" />
                        <asp:BoundField DataField="state_name" HeaderText="State" />
                        <asp:BoundField DataField="district_name" HeaderText="District" />
                        <asp:BoundField DataField="place_name" HeaderText="Place " />
                        <asp:TemplateField HeaderText="Proof f Org.">
                            <ItemTemplate>
                                <img src="../Assests/Music/<%#Eval("seller_proof1")%>" width="115" height="75"/>
                                <asp:LinkButton ID="lkbtnsellerprooforg" runat="server" CommandArgument='<%# Eval("seller_id") %>' CommandName="view">view</asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Proof Of Id.">
                            <ItemTemplate>
                               <img src="../Assests/Music/<%#Eval("seller_proof2")%>" width="75" height="75"/>
                                <asp:LinkButton ID="lkbtnsellerproofid" runat="server" CommandArgument='<%# Eval("seller_id") %>' CommandName="view1">view</asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="seller_date" HeaderText="Date" />
                        <asp:TemplateField HeaderText="Accept">
                            <ItemTemplate>
                                <asp:Button ID="btnselleraccept" runat="server" CommandArgument='<%# Eval("seller_id") %>' CommandName="ac" Text="Accept" ControlStyle-CssClass="typcn typcn-edit btn-icon-append btn btn-success btn-sm btn-icon-text mr-4" />
                            </ItemTemplate>
                        </asp:TemplateField>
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
            <td>
                &nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>



</asp:Content>
