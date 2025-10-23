<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ReportPIE.aspx.cs" Inherits="MusicalInstruments.Admin.WebForm15" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
    <style type="text/css">
    .auto-style1 {
        width: 979px;
    }
    .auto-style3 {
        width: 881px;
    }
    .auto-style4 {
        width: 979px;
        height: 179px;
    }
    .auto-style5 {
        width: 881px;
        height: 179px;
    }
    .auto-style6 {
        height: 179px;
    }
    .auto-style7 {
        width: 979px;
        height: 51px;
    }
    .auto-style8 {
        width: 881px;
        height: 51px;
    }
    .auto-style9 {
        height: 51px;
    }
</style>
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style7"></td>
            <td class="auto-style8"></td>
            <td class="auto-style9"></td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;
                <asp:Label ID="Label1" runat="server" Font-Bold="True" Text="PieChart For Most Ordered Category"></asp:Label>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style3">
    <asp:Chart ID="Chart1" runat="server" Height="400px" Width="466px" style="margin-right:508px; margin-top:16px; margin-left: 56px;" >
         <Legends>
            <asp:Legend Alignment="Center" Docking="Left" IsTextAutoFit="true" Name="CategoryName" LegendStyle="Table" />
        </Legends>

        <Series>
            <asp:Series Name="Series1" ChartType="Pie"></asp:Series>
        </Series>
        <ChartAreas>
            <asp:ChartArea Name="ChartArea1"></asp:ChartArea>
        </ChartAreas>
    </asp:Chart>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style4"></td>
            <td class="auto-style5"></td>
            <td class="auto-style6"></td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style3">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
