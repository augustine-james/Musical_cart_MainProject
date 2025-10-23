<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Category.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
        width: 149px;
    }
        .auto-style3 {
            width: 542px;
        }
        .auto-style4 {
            width: 8px;
        }
    .auto-style5 {
        width: 266px;
    }
        .auto-style11 {
            width: 8px;
            height: 46px;
        }
        .auto-style12 {
            width: 266px;
            height: 46px;
        }
        .auto-style13 {
            width: 149px;
            height: 46px;
        }
        .auto-style14 {
            width: 542px;
            height: 46px;
        }
        .auto-style15 {
            height: 46px;
        }
        .auto-style16 {
            width: 8px;
            height: 60px;
        }
        .auto-style17 {
            width: 266px;
            height: 60px;
        }
        .auto-style18 {
            width: 149px;
            height: 60px;
        }
        .auto-style19 {
            width: 542px;
            height: 60px;
        }
        .auto-style20 {
            height: 60px;
        }
        .auto-style21 {
            width: 275px;
        }
        .auto-style22 {
            width: 275px;
            height: 46px;
        }
        .auto-style23 {
            width: 275px;
            height: 60px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table class="auto-style1">
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style21">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style11"></td>
            <td class="auto-style12"></td>
            <td class="auto-style13">Category Name</td>
            <td class="auto-style22">
                <asp:TextBox ID="txtcategory" runat="server" Width="250px" Height="30px" class="form-control" placeholder="Enter a Category"></asp:TextBox>
            </td>
            <td class="auto-style14">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtcategory" ErrorMessage="*Enter a category" style="color: red;"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style15">
                </td>
        </tr>
        <tr>
            <td class="auto-style16"></td>
            <td class="auto-style17"></td>
            <td class="auto-style18">Category Image</td>
            <td class="auto-style23">
                <asp:FileUpload ID="flpcategory" runat="server" Width="250px" class="form-control file-upload-info"/>
            </td>
            <td class="auto-style19">
                <asp:Label ID="Label1" runat="server" ForeColor="#FF9900" Text="*optional"></asp:Label>
            </td>
            <td class="auto-style20">
                </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style21">
                <asp:Button ID="btnsave" runat="server"  Text="Save" Width="115px" OnClick="btnsave_Click" CssClass="btn btn-primary"/>
                <asp:Button ID="btncancel" runat="server"  Text="Cancel" Width="115px" OnClick="btncancel_Click" CssClass="btn btn-secondary" CausesValidation="False" />
            </td>
            <td class="auto-style3">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style21">
                &nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
                <asp:GridView ID="grdDetails" runat="server" CssClass="table table-striped project-orders-table" AutoGenerateColumns="False" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" EmptyDataText="No Records Found!!" OnRowCommand="grdDetails_RowCommand" AllowPaging="True" OnPageIndexChanging="grdDetails_PageIndexChanging">
             <Columns>
                        <asp:TemplateField HeaderText="Sl No">
                            <ItemTemplate>
                                <%# Container.DataItemIndex+1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="category_name" HeaderText="Category" />
                        <asp:TemplateField HeaderText="Cat. Image">
                            <ItemTemplate>
                                <img src="../Assests/Music/<%#Eval("category_image")%>" width="100" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>
                                <asp:Button ID="btncategoryedit" runat="server" CommandArgument='<%# Eval("category_id") %>' CommandName="ed" Text="Edit" CausesValidation="False" ControlStyle-CssClass="typcn typcn-edit btn-icon-append btn btn-success btn-sm btn-icon-text mr-4"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="DELETE">
                            <ItemTemplate>
                                <asp:Button ID="Button1" runat="server" CommandArgument='<%# Eval("category_id") %>' CommandName="del" Text="Delete" CausesValidation="False" ControlStyle-CssClass="btn btn-danger btn-sm btn-icon-text typcn typcn-delete-outline btn-icon-append "/>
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
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style3">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>

</asp:Content>
