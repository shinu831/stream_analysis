<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="su_stream.aspx.cs" Inherits="stream_analysis.admin.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4>Sub streams</h4>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                            
                            <li class="breadcrumb-item"><a href="javascript:void(0);">Sub Stream</a></li>
                        </ol>
                    </div>
                </div>
				
				<div class="row">
					<div class="col-xl-12 col-xxl-12 col-sm-12">
                        <div class="card">
                            <div class="card-header">
								<h5 class="card-title">Sub Stream</h5>
							</div>
							<div class="card-body">
                                <form action="#" method="post">
									<div class="row">

										<%--<div class="col-sm-6">
				<div class="form-group">
								<label for="stream id" class="form-label">Main Stream Id</label>
								<asp:TextBox ID="txt_id" runat="server" placeholder="Enter Id" class="form-control" required></asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter id" ControlToValidate="txt_id" ForeColor="Red"></asp:RequiredFieldValidator>
				</div>--%>

											<div class="col-sm-6">
				<div class="form-group">
								<label for="stream id" class="form-label">Main Stream Name</label>
								<asp:TextBox ID="txt_main" runat="server" placeholder="Enter Sub stream" class="form-control" required></asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter Stream" ControlToValidate="txt_main" ForeColor="Red"></asp:RequiredFieldValidator>
				</div>
</div>

										<div class="col-sm-6">
											<div class="form-group">
												<label for="stream id" class="form-label">Sub Stream Name</label>
												<asp:TextBox ID="txt_sub" runat="server" placeholder="Enter Sub stream" class="form-control" required></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Stream" ControlToValidate="txt_sub" ForeColor="Red"></asp:RequiredFieldValidator>
											</div>
										</div>
										</div>
										<div class="col-sm-6">
											<div class="form-group">
												<label for="college" class="form-label">Description</label>
												<asp:TextBox ID="txt_desc" runat="server" placeholder="Enter Description" type="text" class="form-control" Rows="4"  Columns="5" TextMode="MultiLine" required></asp:TextBox>
                                                   <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Stream" ControlToValidate="txt_desc"  ForeColor="Red"></asp:RequiredFieldValidator>

											</div>
										</div>
									<div class="col-sm-6">
				<div class="form-group">
								<label for="college" class="form-label">File Upload</label>
                                              <asp:FileUpload ID="file_attachment"  runat="server" />						
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Choose File" ControlToValidate="file_attachment"  ForeColor="Red"></asp:RequiredFieldValidator>

				</div>
</div>
										
                                       
										
										<div class="col-lg-12 col-md-12 col-sm-12">
											<asp:Button ID="Button1" runat="server" Text="Add" class="btn btn-primary" Onclick="Button1_Click" />
											<asp:Button ID="Button2" runat="server" Text="Cancel"  class="btn btn-danger light" OnClick="Button2_Click" />
										</div>
							</div>		</div>
				     </div>
            </div>
        </div>

</asp:Content>
