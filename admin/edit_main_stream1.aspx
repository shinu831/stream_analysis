<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="edit_main_stream1.aspx.cs" Inherits="stream_analysis.admin.WebForm10" %>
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
                        <h4>Add Departments</h4>
                    </div>
                </div>
                <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                    <ol class="breadcrumb">
                        
                        <li class="breadcrumb-item"><a href="javascript:void(0);">Departments</a></li>
                        <li class="breadcrumb-item active"><a href="javascript:void(0);">Add Departments</a></li>
                    </ol>
                </div>
            </div>
			
			<div class="row">
				<div class="col-xl-12 col-xxl-12 col-sm-12">
                    <div class="card">
                        <div class="card-header">
							<h5 class="card-title">Add Department</h5>
						</div>
						<div class="card-body">
                            <form action="#" method="post">
								<div class="row">
									<div class="col-sm-6">
										<div class="form-group">
				<label for="stream id" class="form-label">Main Stream</label>
								<asp:TextBox ID="txt_main" runat="server" placeholder="main stream" class="form-control" required></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter stream" ControlToValidate="txt_main" ForeColor="Red"></asp:RequiredFieldValidator>
				</div>
</div>
<div class="col-sm-6">
				<div class="form-group">
								<label for="college" class="form-label">Sub Stream</label>
								<asp:TextBox ID="txt_sub" runat="server" placeholder="sub stream" type="text" class="form-control" required></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter sub stream" ControlToValidate="txt_sub" ForeColor="Red"></asp:RequiredFieldValidator>

				</div>
</div>
<div class="col-sm-6">
  <div class="form-group">
   	<label for="department Name" class="form-label">College</label>
     <asp:TextBox ID="txt_clg" runat="server" placeholder="College Name" type="text" class="form-control" required></asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter college" ControlToValidate="txt_clg" ForeColor="Red"></asp:RequiredFieldValidator>

   </div>
 </div>
<div class="col-sm-6">
	<div class="form-group">
     <label for="Start_Date" class="form-label">Stream Start Date</label>
      <asp:TextBox ID="txt_start_date" runat="server" placeholder=" Start Date" type="text" class="form-control" required></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter date" ControlToValidate="txt_start_date" ForeColor="Red"></asp:RequiredFieldValidator>

   </div>
</div>
								
									
									
									<div class="col-lg-12 col-md-12 col-sm-12">
                                        <asp:Button ID="Button3" runat="server" Text="Submit" class="btn btn-primary" Onclick="Button3_Click" />
									</div>
								</div>
			     </div>
        
    </div>
    <!--**********************************
        Content body end
    ***********************************-->


   
</div>



</asp:Content>
