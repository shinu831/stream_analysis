<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="add_stream.aspx.cs" Inherits="stream_analysis.admin.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
                            <li class="breadcrumb-item active"><a href="add_stream.aspx">Add Streams</a></li>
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
												<asp:TextBox ID="txt_guide" runat="server" class="form-control" style="width:90%" placeholder="Guide"  required></asp:TextBox>
												<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Guide" ControlToValidate="txt_guide" ForeColor="Red"></asp:RequiredFieldValidator>
											</div>
										</div>
										
										<div class="col-lg-12 col-md-12 col-sm-12">
											<div class="form-group">
												<label class="form-label" for="College">College</label>
												<asp:TextBox ID="txt_College_name" runat="server" placeholder="college Details" class="form-control" rows="5" required></asp:TextBox>
											<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter details" ControlToValidate="txt_College_name" ForeColor="Red"></asp:RequiredFieldValidator>

											</div>
										</div>
										<div class="col-sm-6">
											<div class="form-group">
												<div class="input-hasicon mb-xl-0 mb-3">
												<label class="form-label" for="Career LIst">Careers</label>
													<asp:DropDownList ID="drop" runat="server" class="form-select">
														<asp:ListItem Text="--select career--" Value=""/>
                                                        <asp:ListItem>Accountancy</asp:ListItem>
                                                        <asp:ListItem>	Business Studies</asp:ListItem>
                                                        <asp:ListItem>Economics</asp:ListItem>
                                                        <asp:ListItem>History</asp:ListItem>
                                                        <asp:ListItem>Pyschology</asp:ListItem>
														<asp:ListItem>Sociology</asp:ListItem>
														<asp:ListItem>Political Science</asp:ListItem>
														<asp:ListItem>	Fine Arts</asp:ListItem>
														<asp:ListItem>Medical</asp:ListItem>
														<asp:ListItem>Engineering</asp:ListItem>
														<asp:ListItem>Biotechnology</asp:ListItem>
														<asp:ListItem>Pharmacy</asp:ListItem>
														<asp:ListItem>Agriculture</asp:ListItem>
                                                    </asp:DropDownList>
												</div>
											</div>
										</div>
								<div class="col-lg-12 col-md-12 col-sm-12">
			                	<div class="form-group">
								<label class="form-label" for="Stream Name">Stream Name</label>
									<asp:TextBox ID="txt_ame" runat="server" placeholder="stream name" class="form-control"  ></asp:TextBox>
									<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter name" ControlToValidate="txt_ame" ForeColor="Red"></asp:RequiredFieldValidator>

				                    </div>
                                     </div>
										<div class="col-lg-12 col-md-12 col-sm-12">
											<asp:Button ID="Button1" runat="server" Text="Submit" class="btn btn-primary" OnClick="Button1_Click" />
											<asp:Button ID="Button2" runat="server" Text="Cancel" class="btn btn-danger light" OnClick="Button2_Click"/>
										</div>
									</div>
						</div>
					</div>
				</div>
        </div>
				</div>
			</div>
        <!--**********************************
            Content body end
        ***********************************-->
	   <!--**********************************
       Footer start
   ***********************************-->
   <div class="footer">
       <div class="copyright">
           <p>Copyright © Designed &amp; Developed by <a href="http://dexignlab.com/" target="_blank">DexignLab</a> 2023</p>
       </div>
   </div>
   <!--**********************************
       Footer end
   ***********************************-->
</asp:Content>
