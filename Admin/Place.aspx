<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Place.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    

    
    <style type="text/css">
        .auto-style1 {
            width: 217px;
        }
        .auto-style2 {
            width: 145px;
        }
        .auto-style3 {
            width: 217px;
            height: 47px;
        }
        .auto-style4 {
            width: 145px;
            height: 47px;
        }
        .auto-style5 {
            height: 36px;
        }
        .auto-style6 {
            height: 47px;
        }
        .auto-style7 {
            width: 217px;
            height: 38px;
        }
        .auto-style8 {
            width: 217px;
            height: 52px;
        }
        .auto-style9 {
            width: 145px;
            height: 52px;
        }
        .auto-style10 {
            height: 52px;
        }
    </style>
    

    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style3"></td>
            <td class="auto-style4">Choose State</td>
            <td class="auto-style6">
                <asp:DropDownList ID="ddlstate" runat="server" AutoPostBack="True" Width="254px">
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="valstate" runat="server" ControlToValidate="ddlstate" ErrorMessage="*select a state" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style6"></td>
        </tr>
        <tr>
            <td class="auto-style8"></td>
            <td class="auto-style9">Choose District </td>
            <td class="auto-style10">
                <asp:DropDownList ID="ddldistrict" runat="server" Width="254px" AutoPostBack="True">
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="valdistrict" runat="server" ControlToValidate="ddldistrict" ErrorMessage="*Select a District" InitialValue="--select--" style="color: red;"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style10"></td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">Place Name</td>
            <td class="auto-style5">
                <asp:TextBox ID="txtplacename" runat="server" CssClass="auto-style7" Width="250px" Height="30px" class="form-control" placeholder="Enter a Place"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtplacename" ErrorMessage="*Enter Place" style="color: red;"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style5">
                <asp:Button ID="btnsave" runat="server" OnClick="btnsave_Click" Text="Save" CssClass="btn btn-primary" Width="115px" />
                <asp:Button ID="btncancel" runat="server" OnClick="btncancel_Click" Text="Cancel" CssClass="btn btn-secondary" Width="115px" CausesValidation="False" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
    <asp:GridView ID="grdDetails" runat="server" AutoGenerateColumns="False" CssClass="table table-striped project-orders-table" EmptyDataText="No Record Found!!!" OnRowCommand="grdDetails_RowCommand" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" AllowPaging="True" PageSize="9" OnPageIndexChanging="grdDetails_PageIndexChanging"  >
        <Columns>
            <asp:TemplateField HeaderText="Sl No">
                <ItemTemplate>
                      <%# Container.DataItemIndex+1 %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="state_name" HeaderText="State " />
            <asp:BoundField DataField="district_name" HeaderText="District" />
            <asp:BoundField DataField="place_name" HeaderText="Place" />
            <asp:TemplateField HeaderText="Edit">
                <ItemTemplate>
                    <asp:Button ID="btnplaceedit" runat="server" CommandArgument='<%# Eval("place_id") %>' CommandName="ed" Text="EDIT" CausesValidation="False" ControlStyle-CssClass="typcn typcn-edit btn-icon-append btn btn-success btn-sm btn-icon-text mr-4"/>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Delete">
                <ItemTemplate>
                    <asp:Button ID="btnplacedelete" runat="server" CommandArgument='<%# Eval("place_id") %>' CommandName="del" Text="Delete" CausesValidation="False" ControlStyle-CssClass="btn btn-danger btn-sm btn-icon-text typcn typcn-delete-outline btn-icon-append "/>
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
    <table class="w-100">
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
