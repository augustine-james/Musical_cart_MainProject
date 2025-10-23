<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="District.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
        width: 122px;
    }
        .auto-style3 {
            width: 648px;
        }
    .auto-style4 {
        width: 271px;
    }
        .auto-style5 {
            width: 271px;
            height: 58px;
        }
        .auto-style6 {
            width: 122px;
            height: 58px;
        }
        .auto-style7 {
            width: 648px;
            height: 58px;
        }
        .auto-style8 {
            height: 58px;
        }
    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table class="auto-style1">
        <tr>
            <td class="auto-style5"></td>
            <td class="auto-style6">
                <asp:Label ID="Label1" runat="server" ForeColor="#000066" Text="Select State"></asp:Label>
            </td>
            <td class="auto-style7">
                <asp:DropDownList ID="ddlstate" runat="server" class="typcn typcn-cog-outline text-primary" Width="250px" >
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="ddlstate" ErrorMessage="*please choose a state" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style8"></td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style2">
                <asp:Label ID="Label2" runat="server" ForeColor="#000066" Text="District Name"></asp:Label>
            </td>
            <td class="auto-style3">
                <asp:TextBox ID="txtdistrict" runat="server" Width="250px"  Height="30px" class="form-control" placeholder="Enter district"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtdistrict" ErrorMessage="*Please Enter District" style="color: red;"></asp:RequiredFieldValidator>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                <asp:Button ID="btnsave" runat="server" OnClick="btnsave_Click" Text="Save" CssClass="btn btn-primary" Width="115px" />
                <asp:Button ID="btncancel" runat="server" OnClick="btncancel_Click" Text="Cancel" CssClass="btn btn-secondary" Width="115px" CausesValidation="False" />
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
                <asp:GridView ID="grdDetails" runat="server" AutoGenerateColumns="False" CssClass="table table-striped project-orders-table" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" EmptyDataText="No Record Found!!!" OnRowCommand="grdDetails_RowCommand" AllowPaging="True" PageSize="9" OnPageIndexChanging="grdDetails_PageIndexChanging">
             <Columns>
                        <asp:TemplateField HeaderText="Sl No">
                            <ItemTemplate>
                                  <%# Container.DataItemIndex+1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="state_name" HeaderText="State " />
                        <asp:BoundField DataField="district_name" HeaderText="District" />
                        <asp:TemplateField HeaderText="EDIT">
                            <ItemTemplate>
                                <asp:Button ID="btnedit" runat="server" CommandArgument='<%# Eval("district_id") %>' CommandName="ed" Text="EDIT" CausesValidation="False" ControlStyle-CssClass="typcn typcn-edit btn-icon-append btn btn-success btn-sm btn-icon-text mr-4" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="DELETE">
                            <ItemTemplate>
                                <asp:Button ID="btndistrictdelete" runat="server" CommandArgument='<%# Eval("district_id") %>' CommandName="del" Text="DELETE" CausesValidation="False" ControlStyle-CssClass="btn btn-danger btn-sm btn-icon-text typcn typcn-delete-outline btn-icon-append "/>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
                    <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
                    <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
                    <RowStyle BackColor="White" ForeColor="#003399" />
                    <SelectedRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
                    <SortedAscendingCellStyle BackColor="#EDF6F6" />
                    <SortedAscendingHeaderStyle BackColor="#0D4AC4" />
                    <SortedDescendingCellStyle BackColor="#D6DFDF" />
                    <SortedDescendingHeaderStyle BackColor="#002876" />
                </asp:GridView>
            <table class="auto-style1">
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>


</asp:Content>
