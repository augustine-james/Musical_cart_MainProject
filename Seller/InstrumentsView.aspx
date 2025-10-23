<%@ Page Title="" Language="C#" MasterPageFile="~/Seller/SellerMaster.Master" AutoEventWireup="true" CodeBehind="InstrumentsView.aspx.cs" Inherits="MusicalInstruments.Seller.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
    
    <style type="text/css">
        .auto-style1 {
            width: 132px;
        }
        .auto-style2 {
            width: 151px;
        }
        .auto-style4 {
            width: 200px;
        }
        .auto-style5 {
            width: 165px;
        }
    </style>
   
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style11">
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style5">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style5">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" ForeColor="Black" Text="Select Category :&nbsp;&nbsp; "></asp:Label>
            </td>
            <td class="auto-style8">
                <asp:DropDownList ID="ddl_sellercategory" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddl_sellercategory_SelectedIndexChanged" Width="200px" Height="35px" class="form-control">
                </asp:DropDownList>
            </td>
            <td>
                &nbsp;&nbsp;
                <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Black" Text="Select Brand&nbsp;:"></asp:Label>
            </td>
            <td class="auto-style10"> <asp:DropDownList ID="ddl_sellerbrand" runat="server" OnSelectedIndexChanged="ddl_sellerbrand_SelectedIndexChanged" Width="200px" Height="35px" class="form-control">
                </asp:DropDownList>
                </td>
            <td>
                <asp:Button ID="btn_filter" runat="server" Text="Filter " OnClick="btn_filter_Click" Width="100px" cssclass="btn btn-primary"/>
                <asp:Button ID="btncancel" runat="server" CausesValidation="False" OnClick="btncancel_Click" Text="cancel" Width="100px" cssclass="btn btn-danger"/>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style5">&nbsp;&nbsp;
            </td>
            <td class="auto-style8">
                <asp:RequiredFieldValidator ID="valsellercategory" runat="server" ControlToValidate="ddl_sellercategory" ErrorMessage="*Choose a category" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
            <td></td>
            <td class="auto-style10">
                <asp:RequiredFieldValidator ID="valsellerbrand" runat="server" ControlToValidate="ddl_sellerbrand" ErrorMessage="*Choose a brand" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style5">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;
                </td>
            <td class="auto-style8">
                &nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        </table>
 <asp:GridView ID="grdinstrumentsview" class="table table-striped" runat="server" AutoGenerateColumns="False" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" CellPadding="4" OnRowCommand="grdinstrumentsview_RowCommand" EmptyDataText="No Records Found" Width="1357px" ForeColor="Black" GridLines="None" AllowPaging="True" OnPageIndexChanging="grdinstrumentsview_PageIndexChanging" CssClass="auto-style13" >                    
     <AlternatingRowStyle BackColor="PaleGoldenrod" />
     <Columns>
                        <asp:TemplateField HeaderText="Sl No">
                            <ItemTemplate>
                                 <%# Container.DataItemIndex+1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Image">
                            <ItemTemplate>
                                <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="75" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="instrument_name" HeaderText="Instrument Name" />
                        <asp:BoundField DataField="category_name" HeaderText="Category" />
                        <asp:BoundField DataField="brand_name" HeaderText="Brand" />
                        <asp:BoundField DataField="instrument_stock" HeaderText="Current Stock" />
                        <asp:BoundField DataField="instrument_price" HeaderText="Price" />
                        <asp:BoundField DataField="delivery_charge" HeaderText="Del. Charge" />
                        <asp:BoundField DataField="instrument_description" HeaderText="Description" />
                        <asp:BoundField DataField="instrument_date" HeaderText="Date and Time" />
                        <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>
                                <asp:Button ID="btneditinstrument" runat="server" Text="Edit"  CommandArgument='<%# Eval("instrument_id") %>' CommandName="ed" CausesValidation="False" cssclass="btn btn-primary"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:Button ID="btndeleteinstrument" runat="server"  Text="Delete" CommandArgument='<%# Eval("instrument_id") %>' CommandName="del" CausesValidation="False"  cssclass="btn btn-danger"/>
                            </ItemTemplate>
                        </asp:TemplateField>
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
            <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
