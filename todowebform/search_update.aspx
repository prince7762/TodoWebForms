<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="search_update.aspx.cs" Inherits="todowebform.Search" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">

        .auto-style10 {
            width: 34%;
            height: 274px;
        }
        .auto-style11 {
            height: 31px;
            text-align: center;
        }
        .auto-style13 {
            text-align: left;
            height: 184px;
        }
        .auto-style14 {
            height: 31px;
            text-align: left;
            width: 91px;
        }
        .auto-style15 {
            height: 31px;
        }
        .auto-style10 {
             width: 57%;
            height: 337px;
            /*margin-bottom: 0px;*/
    margin: 0 auto;
    border: 2px solid black;
    border-collapse: collapse;
   
  
}

.auto-style10 td, 
.auto-style10 th {
    /*border: none;*/
    border: 1px solid black;
    padding:1px;
}

body{
     /*background-image:url("image\oritos.jpeg");*/
     /*background-image: url("../image/oritos.jpeg");
     width:auto;
     height:auto;*/
      background: linear-gradient(to right, #f5f7fa, #c3cfe2);
    background-size: cover;
    font-family: Arial, sans-serif;

}

    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
    <table class="auto-style10" >
        <tr>
            <td class="auto-style14">
                <asp:Label ID="Label11" runat="server" style="font-weight: 700" Text="TextID"></asp:Label>
            </td>
            <td class="auto-style11">
                <asp:TextBox ID="TextBox1" runat="server" style="font-weight: 700" Height="30px" placeholder="Enter Id"></asp:TextBox>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Button2" runat="server" Text="Search" OnClick="Button2_Click" style="font-weight: 700" Height="38px" Width="102px" />
            </td>
        </tr>
        <tr>
            <td class="auto-style14">
                <strong style="text-align: right">Task_id&nbsp;</strong></td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server" ReadOnly="True" Height="29px"></asp:TextBox>
            </td>
            
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Task_description</strong></td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server" Height="30px"></asp:TextBox>
            </td>
           
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Task_due_date</strong></td>
            <td>
                <asp:TextBox ID="TextBox4" runat="server" Height="30px"></asp:TextBox>
            </td>
           
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Task_status</strong></td>
            <td>
                <asp:TextBox ID="TextBox5" runat="server" Height="30px"></asp:TextBox>
            </td>
           
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Task_priorty</strong></td>
            <td class="auto-style15">
                <asp:TextBox ID="TextBox6" runat="server" Height="30px"></asp:TextBox>
            </td>
           
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Creation_date</strong></td>
            <td>
                <asp:TextBox ID="TextBox7" runat="server" Height="30px"></asp:TextBox>
            </td>
            
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Creator_name</strong></td>
            <td>
                <asp:TextBox ID="TextBox8" runat="server" Height="30px"></asp:TextBox>
            </td>
            
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Creator_id</strong></td>
            <td>
                <asp:TextBox ID="TextBox9" runat="server" Height="30px"></asp:TextBox>
            </td>

        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Last_update_date</strong></td>
            <td>
                <asp:TextBox ID="TextBox10" runat="server" Height="30px"></asp:TextBox>
            </td>
           
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Last_editor_name</strong></td>
            <td>
                <asp:TextBox ID="TextBox11" runat="server" Height="30px"></asp:TextBox>
            </td>
           
        </tr>
        <tr>
            <td class="auto-style14">
                <strong>Last_editor_id</strong></td>
            <td>
                <asp:TextBox ID="TextBox12" runat="server" Height="30px"></asp:TextBox>
            </td>
          
        </tr>
        <tr>
            <td style="text-align: center">
                <asp:Button ID="Button5" runat="server" Font-Bold="True" Height="36px" OnClick="Button5_Click" Text="Previous" Width="91px" />
            </td>
            <td style="text-align: center">
                <asp:Button ID="Button3" runat="server" Text="Update" Font-Bold="True" OnClick="Button3_Click" style="font-weight: 700" Height="37px" Width="96px" />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Button ID="Button4" runat="server" Font-Bold="True" OnClick="Button4_Click" Text="Delete" style="font-weight: 700" Height="37px" Width="87px" />
            </td>

        </tr>
        <tr>
            <td class="auto-style13" colspan="2">
                <asp:GridView ID="GridView1" runat="server" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" style="text-align: center">
                    <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
                    <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
                    <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
                    <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
                    <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#FFF1D4" />
                    <SortedAscendingHeaderStyle BackColor="#B95C30" />
                    <SortedDescendingCellStyle BackColor="#F1E5CE" />
                    <SortedDescendingHeaderStyle BackColor="#93451F" />
                </asp:GridView>
            </td>
        </tr>
    </table>
    
    </div>
    </form>
</body>
</html>
