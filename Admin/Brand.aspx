<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Brand.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style3 {
        width: 161px;
    }
        .auto-style4 {
            width: 9px;
        }
        .auto-style5 {
            width: 494px;
        }
        .auto-style6 {
            width: 9px;
            height: 47px;
        }
        .auto-style7 {
            width: 161px;
            height: 47px;
        }
        .auto-style8 {
            width: 285px;
            height: 47px;
        }
        .auto-style9 {
            height: 47px;
        }
    .auto-style10 {
        width: 223px;
        height: 47px;
    }
    .auto-style11 {
        width: 223px;
    }
        .auto-style12 {
            width: 9px;
            height: 49px;
        }
        .auto-style13 {
            width: 223px;
            height: 49px;
        }
        .auto-style14 {
            width: 161px;
            height: 49px;
        }
        .auto-style15 {
            width: 285px;
            height: 49px;
        }
        .auto-style16 {
            height: 49px;
        }
        .auto-style17 {
            width: 285px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style6"></td>
            <td class="auto-style10"></td>
            <td class="auto-style7">Choose Category</td>
            <td class="auto-style8">
                <asp:DropDownList ID="ddlbrandcategory" runat="server" Width="254px">
                    
                </asp:DropDownList>
            </td>
            <td class="auto-style9">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlbrandcategory" ErrorMessage="*Choose a category" InitialValue="--select--" style="color: red;"></asp:RequiredFieldValidator>
                </td>
        </tr>
        <tr>
            <td class="auto-style12"></td>
            <td class="auto-style13"></td>
            <td class="auto-style14">Brand Name</td>
            <td class="auto-style15">
                <asp:TextBox ID="txtbrand" runat="server" Width="250px" Height="30px" class="form-control" placeholder="Enter the Brand"></asp:TextBox>
            </td>
            <td class="auto-style16">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtbrand" ErrorMessage="*Enter a Brand" style="color: red;"></asp:RequiredFieldValidator>
                </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style17">
                <asp:Button ID="txtbrandsave" runat="server" OnClick="txtbrandsave_Click" Text="Save" Width="115px" CssClass="btn btn-primary"/>
                <asp:Button ID="txtbrandcancel" runat="server" OnClick="txtbrandcancel_Click" Text="Cancel" Width="115px" CssClass="btn btn-secondary" CausesValidation="False" />
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style17">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style17">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
                <asp:GridView ID="grdbrandview" runat="server" AutoGenerateColumns="False" CssClass="table table-striped project-orders-table" OnRowCommand="grdbrandview_RowCommand" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" EmptyDataText="No Records Found!!" AllowPaging="True" OnPageIndexChanging="grdbrandview_PageIndexChanging">
                    <Columns>
                        <asp:TemplateField HeaderText="Sl No">
                            <ItemTemplate>
                                  <%# Container.DataItemIndex+1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="brand_name" HeaderText="Brand " />
                        <asp:BoundField DataField="category_name" HeaderText="Category " />
                        <asp:TemplateField HeaderText="Cat. Image">
                            <ItemTemplate>
                                <img src="../Assests/Music/<%#Eval("category_image")%>" width="95" height="50"/><br />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>
                                <asp:Button ID="btnbrandedit" runat="server"  CommandArgument='<%# Eval("brand_id") %>' CommandName="ed" Text="Edit"  CausesValidation="False" ControlStyle-CssClass="typcn typcn-edit btn-icon-append btn btn-success btn-sm btn-icon-text mr-4"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button ID="btnbranddelete" runat="server"  CommandArgument='<%# Eval("brand_id") %>' CommandName="del" Text="Delete" ControlStyle-CssClass="btn btn-danger btn-sm btn-icon-text typcn typcn-delete-outline btn-icon-append " CausesValidation="False"/>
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
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style5">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
