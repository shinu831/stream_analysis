<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="edit_stream.aspx.cs" Inherits="stream_analysis.admin.WebForm12" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <!-- row -->
eHolderID="ContentPlaceHolder1" runat="server">
     <!--**********************************
            Content body start
        ***********************************-->
        <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4>Add Stream</h4>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                            
                            <li class="breadcrumb-item"><a href="javascript:void(0);">Streams</a></li>
                            <li class="breadcrumb-item active"><a href="javascript:void(0);">Add Streams</a></li>
                        </ol>
                    </div>
                </div>
				
				<div class="row">
					<div class="col-lg-12">
						<div class="card">
							<div class="card-header">
								<h4 class="card-title">Stream Details</h4>
							</div>
							<div class="card-body">
									<div class="row">
										<div class="col-sm-6">
											<div class="form-group">
												<label class="form-label" for="Guide">Guide</label>
												<asp:TextBox ID="txt_guide" runat="server" class="form-control" placeholder="Guide" required></asp:TextBox>
											</div>
										</div>
										<div class="col-sm-6">
											<div class="form-group">
												<label class="form-label" for="u_id">user id</label>
												<asp:TextBox ID="txt_user" runat="server" class="form-control" placeholder="user id" required></asp:TextBox>
											</div>
										</div>
										<div class="col-lg-12 col-md-12 col-sm-12">
											<div class="form-group">
												<label class="form-label" for="College">College</label>
												<asp:TextBox ID="txt_College_name" runat="server" placeholder="college Details" class="form-control" rows="5" required></asp:TextBox>
											</div>
										</div>
										<div class="col-sm-6">
											<div class="form-group">
												<div class="input-hasicon mb-xl-0 mb-3">
												<label class="form-label" for="Career LIst">Careers</label>
													<asp:DropDownList ID="drop" runat="server">
                                                        <asp:ListItem>Accountants</asp:ListItem>
                                                        <asp:ListItem>Animation Course</asp:ListItem>
                                                        <asp:ListItem>Coputer Science and Engineering</asp:ListItem>
                                                        <asp:ListItem>Diploma and Accounting</asp:ListItem>
                                                        <asp:ListItem>Web Developer</asp:ListItem>
														<asp:ListItem>financial analyst</asp:ListItem>
														<asp:ListItem>marketing manager</asp:ListItem>
														<asp:ListItem>Financial consultant</asp:ListItem>
														<asp:ListItem>Entrepreneur</asp:ListItem>
														<asp:ListItem>finance</asp:ListItem>
														<asp:ListItem>consulting</asp:ListItem>
                                                    </asp:DropDownList>
												</div>
											</div>
										</div>
								<div class="col-lg-12 col-md-12 col-sm-12">
			                	<div class="form-group">
								<label class="form-label" for="Stream Name">Stream Name</label>
									<asp:TextBox ID="txt_name" runat="server" placeholder="stream name" class="form-control"  ></asp:TextBox>
				                    </div>
                                     </div>
								<div class="col-lg-12 col-md-12 col-sm-12">
									<asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" />
								</div>
							</div>
				</div>
</div>
			</div>
		</div>
	
</asp:Content>
