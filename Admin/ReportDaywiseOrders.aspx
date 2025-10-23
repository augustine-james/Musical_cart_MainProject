<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ReportDaywiseOrders.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm17" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 326px;
        }
        .auto-style3 {
            width: 271px;
        }
        .auto-style5 {
            width: 154px;
        }
        .auto-style6 {
            width: 120px;
        }
        .auto-style7 {
            width: 113px;
        }
        .auto-style8 {
            width: 253px;
        }
        .auto-style9 {
            height: 272px;
        }
        .auto-style10 {
            width: 326px;
            height: 272px;
        }
        .auto-style11 {
        width: 101px;
    }
    </style>
   <script type="text/javascript">
       function setMaxDate() {
           var today = new Date();
           var dd = today.getDate();
           var mm = today.getMonth() + 1; //January is 0!
           var yyyy = today.getFullYear();

           if (dd < 10) {
               dd = '0' + dd;
           }

           if (mm < 10) {
               mm = '0' + mm;
           }

           today = yyyy + '-' + mm + '-' + dd;
           document.getElementById('txtfrom').setAttribute('max', today);

           var fromDate = document.getElementById('txtfrom').value;
           document.getElementById('txtto').setAttribute('min', fromDate);
           document.getElementById('txtto').setAttribute('max', today);
       }
   </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style6">
                <asp:Label ID="Label1" runat="server" Text="From Date"></asp:Label>
                :</td>
            <td class="auto-style3">
                <asp:TextBox ID="txtfrom" runat="server" TextMode="Date" Width="200px" class="form-control" Height="40px" onfocus="setMaxDate();" ClientIDMode="Static"></asp:TextBox>
               
            </td>
            <td class="auto-style7">
                <asp:Label ID="Label2" runat="server" Text="To Date"></asp:Label>
                :</td>
            <td class="auto-style8">
                <asp:TextBox ID="txtto" runat="server" TextMode="Date" Width="200px" class="form-control" Height="40px" onfocus="setMaxDate();" ClientIDMode="Static"></asp:TextBox>
            </td>
            <td class="auto-style11">
                <asp:Button ID="btnoerdersget" runat="server" OnClick="btnoerdersget_Click" Text="Get" CssClass="btn btn-primary" Width="100px"/>
            </td>
            <td>
                <asp:Button ID="Button1" runat="server" Text="View All" CssClass="btn btn-warning" OnClick="Button1_Click" Width="100px"/>
            </td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
    <p>
        <asp:GridView ID="grdreport1" runat="server" CssClass="table table-striped project-orders-table" AutoGenerateColumns="False" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" EmptyDataText="No records found!!">
            <Columns>
                <asp:TemplateField HeaderText="Sl No.">
                    <ItemTemplate>
                      <%# Container.DataItemIndex+1 %>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="User Image">
                    <ItemTemplate>
                       <img src="../Assests/Music/<%#Eval("user_photo")%>" width="100" height="75"/>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="user_name" HeaderText="User Name" />
                <asp:TemplateField HeaderText="Ins. Image">
                    <ItemTemplate>
                      <img src="../Assests/Music/<%#Eval("instrument_image1")%>" width="100" height="75"/>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="instrument_name" HeaderText="Ins. Name" />
                <asp:BoundField DataField="category_name" HeaderText="Category" />
                <asp:BoundField DataField="brand_name" HeaderText="Brand" />
                <asp:BoundField DataField="transactionid" HeaderText="Transaction ID" />
                <asp:BoundField DataField="delivery_status" HeaderText="Progress" />
                <asp:BoundField DataField="payment_date" HeaderText="Payment Date" />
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
    </p>
    <table class="w-100">
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style9"></td>
            <td class="auto-style10"></td>
            <td class="auto-style9"></td>
            <td class="auto-style9"></td>
            <td class="auto-style9"></td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
