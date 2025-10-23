<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="SellersInstrumentView.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm16" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 144px;
        }
        .auto-style3 {
            width: 281px;
        }
        .auto-style4 {
            width: 775px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">Choose Seller</td>
            <td class="auto-style4">
                <asp:DropDownList ID="ddlsellerselect" runat="server" Width="250px" OnSelectedIndexChanged="ddlsellerselect_SelectedIndexChanged" Height="40px">
                </asp:DropDownList>
                <asp:Button ID="btnsellerview" runat="server" OnClick="btnsellerview_Click" Text="view" Width="90px" cssclass="btn btn-primary"/>
            &nbsp;<asp:Button ID="btncancel" runat="server" CausesValidation="False" OnClick="btncancel_Click" Text="Cancel" Width="90px" cssclass="btn btn-secondary"/>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlsellerselect" ErrorMessage="*Please Select a seller" ForeColor="Red" InitialValue="--select--"></asp:RequiredFieldValidator>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">
                &nbsp;</td>
            <td>
                <asp:ImageButton ID="ImageButton1" runat="server" Height="35px" ImageUrl="~/Admin/images/Excel.png" Width="130px" OnClick="ImageButton1_Click" CausesValidation="False" />
            </td>
        </tr>
        <tr>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        </table>
                <asp:GridView ID="grdDetails" runat="server" CssClass="table table-striped project-orders-table" AutoGenerateColumns="False" EmptyDataText="No Record Found!!!"  AllowPaging="True" OnPageIndexChanging="grdDetails_PageIndexChanging" PageSize="9"  >
             <Columns>
                        <asp:TemplateField HeaderText="Sl No.">
                            <ItemTemplate>
                                 <%# Container.DataItemIndex+1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="seller_name" HeaderText="Seller Name" />
                        <asp:BoundField DataField="instrument_name" HeaderText="Instrument Name" />
                        <asp:BoundField DataField="category_name" HeaderText="Category" />
                        <asp:BoundField DataField="brand_name" HeaderText="Brand" />
                        <asp:BoundField DataField="instrument_price" HeaderText="Price" />
                        <asp:BoundField DataField="delivery_charge" HeaderText="Del. Charge" />
                        <asp:BoundField DataField="instrument_stock" HeaderText="Current Stock" />
                        <asp:BoundField DataField="instrument_description" HeaderText="Description" />
                        <asp:BoundField DataField="instrument_date" HeaderText="Date &amp; Time" />
                    </Columns>
                </asp:GridView>
            <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
