<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="State.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm19" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
        width: 111px;
    }
    .auto-style3 {
        width: 293px;
    }
        .auto-style4 {
            width: 257px;
        }
        .auto-style5 {
            width: 293px;
            height: 65px;
        }
        .auto-style6 {
            width: 111px;
            height: 65px;
        }
        .auto-style7 {
            width: 257px;
            height: 65px;
        }
        .auto-style8 {
            height: 65px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style5"></td>
            <td class="auto-style6">State Name</td>
            <td class="auto-style7">
                <asp:TextBox ID="txtstate" runat="server" Width="250px" Height="30px" class="form-control" placeholder="Enter a State"></asp:TextBox>
            </td>
            <td class="auto-style8">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtstate" ErrorMessage="*Enter a state name" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">
                <asp:Button ID="btnstatesave" runat="server" OnClick="btnstatesave_Click" Text="Save" CssClass="btn btn-primary" Width="115px" />
                <asp:Button ID="btnstatecancel" runat="server" OnClick="btnstatecancel_Click" Text="Cancel" CssClass="btn btn-secondary" Width="115px" CausesValidation="False" />
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        </table>
                <asp:GridView ID="grdstate" runat="server" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand" BackColor="White" CssClass="table table-striped project-orders-table" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" AllowPaging="True" PageSize="9" OnPageIndexChanging="grdstate_PageIndexChanging1">
                    <Columns>
                        <asp:TemplateField HeaderText="Sl No">
                            <ItemTemplate>
                                 <%# Container.DataItemIndex+1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="state_name" HeaderText="State Name" />
                        <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>
                                <asp:Button ID="btnstateedit" runat="server" CommandArgument='<%# Eval("state_id") %>' CommandName="ed" Text="EDIT" CausesValidation="False" ControlStyle-CssClass="typcn typcn-edit btn-icon-append btn btn-success btn-sm btn-icon-text mr-4" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button ID="btnstatedelete" runat="server" CommandArgument='<%# Eval("state_id") %>' CommandName="del" Text="DELETE" CausesValidation="False" ControlStyle-CssClass="btn btn-danger btn-sm btn-icon-text typcn typcn-delete-outline btn-icon-append "/>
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
            <table class="auto-style1">
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        </table>
            <table class="auto-style1">
        <tr>
            <td class="auto-style3">&nbsp;</td>
        </tr>
    </table>
</asp:Content>
