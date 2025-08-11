<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="edit_result.aspx.cs" Inherits="stream_analysis.admin.WebForm29" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	            <div class="container-fluid bg-dark-subtle">

                <div class="content-body">
            <div class="container-fluidbg-dark-subtle ">  
			    

    <div class="container mt-2">
        <h1 class="text-center" > Stream Analysis</h1>

        <!-- Student Details Card -->
        <div class="card mb-1">
            <div class="card-header bg-primary text-white">
               <h3> Add Student Result</h3>
            </div>
             <div class="card-body">
                  <form action="#" method="post">
									<div class="row">
										<%--<div class="col-sm-6">
											<div class="form-group">
												<label class="form-label" for="rslt_id">Result Id</label>
												<asp:TextBox ID="txt_rslt_id" runat="server" class="form-control" required></asp:TextBox>
												<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Id" ControlToValidate="txt_rslt_id" ForeColor="Red"></asp:RequiredFieldValidator>
											</div>
										</div>--%>
										<div class="col-sm-6">
											<div class="form-group">
												<label class="form-label" for="stream">Stream</label>
												<asp:TextBox ID="txt_stream" runat="server"  class="form-control" required></asp:TextBox>
											<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Stream" ControlToValidate="txt_stream" ForeColor="Red"></asp:RequiredFieldValidator>

											</div>
										</div>
										<div class="col-sm-6">
											<div class="form-group">
												<label class="form-label" for="users">Uname</label>
												<asp:TextBox ID="txt_uname" runat="server" class="form-control" required></asp:TextBox>
											<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter Username " ControlToValidate="txt_uname" ForeColor="Red"></asp:RequiredFieldValidator>

											</div>
										</div>
										<div class="col-sm-6">
											<div class="form-group">
												<label class="form-label" for="users">u_id</label>
												<asp:TextBox ID="txt_uid" runat="server" class="form-control" required></asp:TextBox>
												<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter Id " ControlToValidate="txt_uid" ForeColor="Red"></asp:RequiredFieldValidator>

												</div>
											</div>
										</div>
										<div class="col-sm-6">
											<div class="form-group">
												<label class="form-label" for="category">Category</label>
												<asp:TextBox ID="txt_cat" runat="server" class="form-control" required></asp:TextBox>
												<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Enter result category " ControlToValidate="txt_cat" ForeColor="Red"></asp:RequiredFieldValidator>

											</div>
										</div>

					  					  <div class="col-sm-6">
				            <div class="form-group">
								<label class="form-label" for="category">Total Mark</label>
								<asp:TextBox ID="txt_total_mark" runat="server" class="form-control" required></asp:TextBox>
								<asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Enter Mark " ControlToValidate="txt_total_mark" ForeColor="Red"></asp:RequiredFieldValidator>
				           </div>
                     </div>

					   <div class="col-sm-6">
       <div class="form-group">
					<label class="form-label" for="category">Test Mark</label>
					<asp:TextBox ID="txt_test_mark" runat="server" class="form-control" required></asp:TextBox>
					<asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Enter Mark " ControlToValidate="txt_test_mark" ForeColor="Red"></asp:RequiredFieldValidator>
      </div>
</div>

					   <div class="col-sm-6">
       <div class="form-group">
					<label class="form-label" for="category">Date</label>
       <asp:TextBox ID="txt_date" runat="server"  type="text" class="form-control" TextMode="Date"  required></asp:TextBox>
					<asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="Enter date " ControlToValidate="txt_date" ForeColor="Red"></asp:RequiredFieldValidator>
      </div>
</div>

					   <div class="col-sm-6">
                    <div class="form-group">
					<label class="form-label" for="category">Time</label>
					<asp:TextBox ID="txt_time" runat="server" class="form-control" required></asp:TextBox>
					<asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="Enter time " ControlToValidate="txt_time" ForeColor="Red"></asp:RequiredFieldValidator>
      </div>
</div>

					  					   <div class="col-sm-6">
                    <div class="form-group">
					<label class="form-label" for="category">Stream</label>
					<asp:TextBox ID="TextBox1" runat="server" class="form-control" required></asp:TextBox>
					<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"  ControlToValidate="txt_stream" ForeColor="Red"></asp:RequiredFieldValidator>
      </div>
</div>
</div>

					  <div class="col-lg-12 col-md-12 col-sm-12">

<div class="form-group" >
    <asp:Button ID="btn_submit" runat="server" Text="submit"  class="btn btn-primary" OnClick="btn_submit_Click"/>
    
    </div>



</div>
</div>

          </div>                   
      </div>
       </div>
</asp:Content>
