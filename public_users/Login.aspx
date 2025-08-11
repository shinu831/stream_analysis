<%@ Page Title="" Language="C#" MasterPageFile="~/public_users/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="stream_analysis.public_users.WebForm1" %>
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
                          <br />
                      </div>
                      <h3 class="font-md">Welcome</h3>
                      <p>Nothing Will Work Unless You Do.</p>
                      <asp:TextBox ID="txt_uname" runat="server"  class="form-control" placeholder="Username"></asp:TextBox>
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Valid username" ControlToValidate="txt_uname" ForeColor="Red"></asp:RequiredFieldValidator>
                      <asp:TextBox ID="txt_pswd" runat="server"  class="form-control" placeholder="Password"></asp:TextBox>

                     <%-- <div class="form-group ms-2">
                                        <a class="btn-link" href="register.aspx">Forgot Password?</a>
                                    </div>--%>
                      <br />
                     <asp:Button ID="btn_sign" runat="server" Text="Sign Me In"  style=text-align:center;  OnClick="btn_sign_Click" ForeColor="black" BackColor="#FFC107" />
                      <div>
                          <center> <p>Don't have an account? <a class="text-primary" href="register.aspx">Sign up</a></p>
</center>
                          &nbsp;</div>
                  </div>
              </div>
          </div>
      </div>
  </div>
</asp:Content>
