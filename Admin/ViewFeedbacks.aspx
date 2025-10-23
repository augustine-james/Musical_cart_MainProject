<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ViewFeedbacks.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:GridView ID="GridView1" runat="server" CssClass="table table-striped project-orders-table" AutoGenerateColumns="False" BackColor="White" BorderColor="#3366CC" BorderWidth="1px" CellPadding="4"  Width="1165px" EmptyDataText="No Feedbacks" BorderStyle="None" AllowPaging="True" OnPageIndexChanging="GridView1_PageIndexChanging" PageSize="9">
                    <Columns>
                        <asp:TemplateField HeaderText="User Photo">
                            <ItemTemplate>
                                 <img src="../Assests/Music/<%#Eval("user_photo")%>" width="100" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="user_name" HeaderText="User Name" />
                        <asp:TemplateField HeaderText="Seller Image">
                            <ItemTemplate>
                                <img src="../Assests/Music/<%#Eval("seller_photo")%>" width="100" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="seller_photo" HeaderText="Seller Image" />
                        <asp:TemplateField HeaderText="Ins. Image">
                            <ItemTemplate>
                                 <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="100" height="75"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="instrument_name" HeaderText="Ins. Name" />
                        <asp:BoundField DataField="brand_name" HeaderText="Brand" />
                        <asp:BoundField DataField="feedback_content" HeaderText="Feedback" />
                        <asp:BoundField DataField="feedback_date" HeaderText="Date" />
                    </Columns>
                    <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
                    <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
                    <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
                    <RowStyle BackColor="White" ForeColor="#003399" />
                    <SelectedRowStyle BackColor="#009999" ForeColor="#CCFF99" Font-Bold="True" />
                    <SortedAscendingCellStyle BackColor="#EDF6F6" />
                    <SortedAscendingHeaderStyle BackColor="#0D4AC4" />
                    <SortedDescendingCellStyle BackColor="#D6DFDF" />
                    <SortedDescendingHeaderStyle BackColor="#002876" />
                </asp:GridView>
            </td>
        </tr>
    </table>
</asp:Content>
