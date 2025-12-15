<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="content.aspx.cs" Inherits="todowebform.content" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 57%;
            height: 337px;
            margin-bottom: 0px;
           /*margin: 0 auto;*/
    border: 2px solid black;
    border-collapse: collapse;
;
         
        }
        .auto-style2 {
            height: 33px;
            text-align: left;
            width: 156px;
        }
        .auto-style7 {
            height: 33px;
            width: 103px;
        }
        .auto-style8 {
            width: 103px;
        }
        .auto-style9 {
            width: 156px;
            text-align: left;
        }
        .auto-style12 {
            height: 47px;
        }
        body{
             background: linear-gradient(to right, #f5f7fa, #c3cfe2);
    background-size: cover;
    font-family: Arial, sans-serif;
        }
        </style>
</head>
<body>
    <form id="form1" runat="server">
    <div style="text-align: left">
    
        <table class="auto-style1" border="1" align="center">
            <tr>
                <td class="auto-style9">
                    <asp:Label ID="Label1" runat="server" Text="Task ID" style="font-weight: 700"></asp:Label>
                </td>
                <td class="auto-style8">
                    <asp:TextBox ID="TextBox1" runat="server" Height="30px" placeholder="Enter Id"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="*" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Label ID="Label2" runat="server" Text="Task Description" style="font-weight: 700"></asp:Label>
                </td>
                <td class="auto-style7">
                    <asp:TextBox ID="TextBox2" runat="server" Height="30px" placeholder="Enter Description"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" ErrorMessage="*" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Label ID="Label3" runat="server" Text="Task due date" style="font-weight: 700"></asp:Label>
                </td>
                <td class="auto-style7">
                    <asp:TextBox ID="TextBox3" runat="server" Height="30px" ></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" ErrorMessage="*" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Label ID="Label4" runat="server" Text="Task status" style="font-weight: 700; text-align: center"></asp:Label>
                </td>
                <td class="auto-style7" >
                    <asp:TextBox ID="TextBox4" runat="server" Height="30px" placeholder="Enter Status"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4" ErrorMessage="*" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style9">
                    <asp:Label ID="Label5" runat="server" Text="Task priority" style="font-weight: 700"></asp:Label>
                </td>
                <td class="auto-style8">
                    <asp:DropDownList ID="DropDownList1" runat="server" Width="170px" Height="30px">
                        <asp:ListItem>Low</asp:ListItem>
                        <asp:ListItem>Medium</asp:ListItem>
                        <asp:ListItem>High</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style9">
                    <asp:Label ID="Label6" runat="server" Text="Creation date" style="font-weight: 700"></asp:Label>
                </td>
                <td style="text-align: left" class="auto-style8">
                    <asp:TextBox ID="TextBox7" runat="server" ReadOnly="True"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style9">
                    <asp:Label ID="Label7" runat="server" Text="Creator Name" style="font-weight: 700"></asp:Label>
                </td>
                <td class="auto-style8">
                    <asp:TextBox ID="TextBox5" runat="server" Height="30px" placeholder="Enter Name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox5" ErrorMessage="*" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Label ID="Label8" runat="server" Text="Creator ID" style="font-weight: 700"></asp:Label>
                </td>
                <td class="auto-style7">
                    <asp:TextBox ID="TextBox6" runat="server" Height="30px" placeholder="Enter Id"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox6" ErrorMessage="*" ForeColor="#CC0000"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center" class="auto-style12">
                    &nbsp;<asp:Button ID="Button1" runat="server" Text="Insert" Font-Bold="True" ForeColor="Black" Height="37px" Width="96px" OnClick="Button1_Click" />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
            </tr>
            </table>
    
    </div>
    </form>
    </body>
</html>
