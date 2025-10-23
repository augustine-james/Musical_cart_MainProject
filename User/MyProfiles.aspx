<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMaster.Master" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="MusicalInstruments.User.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 191px;
        }
        .auto-style3 {
            width: 191px;
            height: 208px;
        }
        .auto-style4 {
            height: 208px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style3"></td>
            <td class="auto-style4" id="aaa">
                <asp:DetailsView ID="dtlsuserview" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" Height="50px" Width="248px" AutoGenerateRows="False" OnPageIndexChanging="dtlsuserview_PageIndexChanging" >
                    <EditRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                    <Fields>
                        <asp:BoundField DataField="user_name" HeaderText="Name" />
                        <asp:BoundField DataField="user_contact" HeaderText="Contact No." />
                        <asp:BoundField DataField="user_email" HeaderText="E-Mail" />
                        <asp:BoundField DataField="user_gender" HeaderText="Gender" />
                        <asp:BoundField DataField="district_name" HeaderText="District Name" />
                        <asp:BoundField DataField="place_name" HeaderText="Place Name" />
                        <asp:TemplateField HeaderText="Image">
                            <ItemTemplate>
                              <%--<ItemTemplate>--%>
                               <%-- <img src="../Assests/Music/<%#Eval("user_image")%>" width="100" height="75"/>--%>
                            </ItemTemplate>
                            <%--</ItemTemplate>--%>
                        </asp:TemplateField>
                    </Fields>
                    <FooterStyle BackColor="White" ForeColor="#000066" />
                    <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                    <RowStyle ForeColor="#000066" />
                </asp:DetailsView>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
