<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="profl.aspx.cs" Inherits="stream_analysis.user.WebForm37" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!--**********************************
            Content body start
        ***********************************-->
        <div class="content-body">
            <div class="container-fluid">
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4>Hi, welcome back!</h4>
                            <p class="mb-0">Stream Analysis For Career Choice</p>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item active"><a href="javascript:void(0)">Profile</a></li>
                        </ol>
                    </div>
                </div>
                <!-- row -->
                <div class="row">
                    <div class="col-lg-12">
                        <div class="profile card card-body px-3 pt-3 pb-5">
                            <div class="profile-head">
                                <div class="photo-content">
                                    <div class="cover-photo rounded"></div>
                                </div>
                                <div class="profile-info">
									<div class="profile-photo">
										<img src="images\avatar\360_F_626943533_jnSHy0TpLIi2CWfmnfkpCk4qlsbX5Mq1.jpg"  class="img-fluid rounded-circle" alt="">
									</div>
									<div class="profile-details">
										<div class="profile-name px-3 pt-2">
											<h4 class="text-primary mb-0">
                                                <asp:TextBox ID="txt_uname" runat="server" class="form-control" placeholder="Name" ReadOnly="True"></asp:TextBox>
											</h4>
											<p>User Name</p>
										</div>
										<div class="profile-email px-2 pt-2">
											<h4 class="text-muted mb-0">
                                                <asp:TextBox ID="txt_mail" runat="server" class="form-control" placeholder="Email Address" ReadOnly="True"></asp:TextBox>
											</h4>
											<p>Email</p>
										</div>
                                        <div class="profile-email px-2 pt-2">
				                           <h4 class="text-muted mb-0">
                                               <asp:TextBox ID="txt_test_mark" runat="server" class="form-control" placeholder="Test Mark" ReadOnly="True"></asp:TextBox>
			                            	</h4>
			                            	<p>Test Mark</p>
                                        </div>
                                          <div class="profile-email px-2 pt-2">
                                             <h4 class="text-muted mb-0">
                                                <asp:TextBox ID="txt_category" runat="server" class="form-control" placeholder="Suggested stream" ReadOnly="True"></asp:TextBox>
  	                                          </h4>
  	                                        <p>Suggested stream</p>
                                          </div>
                                        <%-- <div class="profile-email px-2 pt-2">
                                            <h4 class="text-muted mb-0">
                                               <asp:TextBox ID="txt_strm" runat="server" class="form-control" placeholder="Suggested stream" ReadOnly="True"></asp:TextBox>
                                             </h4>
                                            <p>Suggested stream</p>
                                         </div>--%>
										<%--<div class="row">--%>
											</div>
                                        </div>
                                    </div>
                        </div>

                                </div>

                            </div>
                        </div>
                    </div>
											<!-- Modal -->
	
</asp:Content>
