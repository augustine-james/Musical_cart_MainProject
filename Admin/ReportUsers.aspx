<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ReportUsers.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm23" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style2 {
            width: 1243px;
        }
        .auto-style3 {
            width: 1243px;
            height: 37px;
        }
        .auto-style4 {
            height: 37px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3"></td>
            <td class="auto-style4">
                <asp:ImageButton ID="ImageButton1" runat="server" Height="35px" ImageUrl="~/Admin/images/Excel.png" Width="130px" OnClick="ImageButton1_Click" />
            </td>
            <td class="auto-style4">
                </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
                <asp:GridView ID="grduserview" runat="server" CssClass="table table-striped project-orders-table" AutoGenerateColumns="False" EmptyDataText="No Records Found!!" AllowPaging="True" OnPageIndexChanging="grduserview_PageIndexChanging" PageSize="9">
                    <Columns>
                        <asp:TemplateField HeaderText="Sl No">
                            <ItemTemplate>
                                <%# Container.DataItemIndex+1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="user_name" HeaderText="User Name" />
                        <asp:BoundField DataField="user_contact" HeaderText="Contact No." />
                        <asp:BoundField DataField="user_email" HeaderText="E-Mail" />
                        <asp:BoundField DataField="user_gender" HeaderText="Gender" />
<asp:BoundField DataField="state_name" HeaderText="State"></asp:BoundField>
                        <asp:BoundField DataField="district_name" HeaderText="District " />
                        <asp:BoundField DataField="place_name" HeaderText="Place " />
                        <asp:BoundField DataField="user_date" HeaderText="Reg. Date &amp; Time" />
                    </Columns>
                </asp:GridView>
            <table class="w-100">
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
    </table>
</asp:Content>
