<%@ Page Title="" Language="C#" MasterPageFile="~/public_users/Site1.Master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="stream_analysis.public_users.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-body form-left">
        <div class="iofrm-layout">
            <div class="img-holder text-start">
                <div class="bg"></div>
                <div class="info-holder">
                    <img src="images/graphic15.svg" alt="">
                </div>
            </div>
            <div class="form-holder">
                <div class="form-content justify-content-end">
                    <div class="form-items">
                        <div class="website-logo-inside logo-normal">
                              <div class="">
                                 <h1 class="text-warning">Stream Analysis For Carieer Choice</h1>
                              </div>
                            
                        </div>
                        <h3 class="font-md">Get more things done with Loggin platform.</h3>
                      <p>Nothing Will Work Unless You Do.</p>
                        <asp:TextBox ID="txt_uname" runat="server"  class="form-control" placeholder="Name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="enter name" ControlToValidate="txt_uname" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:TextBox ID="txt_mail" runat="server"  class="form-control" placeholder="Email Address" TextMode="Email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="enter valid email" ControlToValidate="txt_mail" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Enter valid email" ControlToValidate="txt_mail" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>

                        <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal">
                            <asp:ListItem>Male</asp:ListItem>
                            <asp:ListItem>Female</asp:ListItem>
                            <asp:ListItem>Others</asp:ListItem>
                        </asp:RadioButtonList>
                        <asp:TextBox ID="txt_pswd" runat="server"  class="form-control" placeholder="Password" TextMode="Password"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="enter password" ControlToValidate="txt_pswd" ForeColor="Red"></asp:RequiredFieldValidator>
                        

                         <asp:TextBox ID="txt_conform_pswd" runat="server"  class="form-control" placeholder=" conform Password"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="enter conform password" ControlToValidate="txt_conform_pswd" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompareValidator2" runat="server" ErrorMessage="does not match" ForeColor="Red" ControlToCompare="txt_conform_pswd" ControlToValidate="txt_pswd"></asp:CompareValidator>


                        <div class="form-button d-flex">
                            <asp:Button ID="Button2" runat="server" Text="Register"  OnClick="Button2_Click" BackColor="#FFC107" Width="104px" Style="text-align:center" />
                             
<%--                            <a href="login.aspx" background-color: #FFC107; display="inline-block"  text-decoration: none; display: inline-block;>Login</a>--%>
                            <a href="login.aspx" style="background-color: #FFC107; margin-left:10px; color: black; padding: 15px 10px;  text-decoration: none; display: inline-block; border-radius: 5px;">Login</a>
<%--                            <asp:Button ID="Button1" runat="server" Text="Login"  BackColor="#FFC107" OnClick="Button1_Click"/>--%>
                            </div>
                     </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
