<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="human.aspx.cs" Inherits="stream_analysis.admin.WebForm33" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                  <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">
	    
             <div class="row page-titles mx-0" style="width:96%">
                 <div class="col-sm-6 p-md-0">
                     <div class="welcome-text">
                         <h4>About Courses</h4>
                     </div>
                 </div>
                 <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                     <ol class="breadcrumb">
                         
                         <li class="breadcrumb-item"><a href="javascript:void(0);">Courses</a></li>
                         <li class="breadcrumb-item active"><a href="javascript:void(0);">About Stream</a></li>
                     </ol>
                 </div>
				 </div>

	
	<div class="row">
		
			<div class="row">
				<div class="col-lg-12">
					<div class="card">
<asp:FileUpload ID="file_attachment"  runat="server" />						
						<div class="card-body">
							<h6 class="mb-0">
								<asp:Label ID="Label4" runat="server" Text="Enter main stream"></asp:Label>
								<asp:TextBox ID="txt_strm" runat="server"  class="form-control" style="width:99%"  required></asp:TextBox>
							<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Stream" ControlToValidate="txt_strm" ForeColor="Red"></asp:RequiredFieldValidator>

							</h6>
						
					
				
				
							
						
							<ul class="list-group list-group-flush">
								<li class="list-group-item  px-0 justify-content-between">
									<asp:Label ID="Label1" runat="server" Text="Label">Duration</asp:Label>
									<span class="mb-0">
										<asp:TextBox ID="txt_duration" runat="server" class="form-control" style="margin-right:50%" Width="99%"  required></asp:TextBox>
									<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter duration" ControlToValidate="txt_duration" ForeColor="Red"></asp:RequiredFieldValidator>

									</span>
								</li>
								
								<li class="list-group-item  px-0 justify-content-between">
									<asp:Label ID="Label2" runat="server" Text="Label">Price</asp:Label>
									<span class="mb-0">
										<asp:TextBox ID="txt_price" runat="server" class="form-control" style="margin-right:50%" Width="99%" required></asp:TextBox>
									<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter fee" ControlToValidate="txt_price" ForeColor="Red"></asp:RequiredFieldValidator>

									</span>
								</li>
								<li class="list-group-item  px-0 justify-content-between">
									<asp:Label ID="Label3" runat="server" Text="Label">Date</asp:Label>
									<span class="mb-0">
										<asp:TextBox ID="txt_date" runat="server" class="form-control" style="margin-right:50%" Width="99%" required></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="enter date" ControlToValidate="txt_date" ForeColor="Red"></asp:RequiredFieldValidator>

									</span>
								</li>
							</ul><br />
					

						

						<h3><asp:TextBox ID="TextBox1" runat="server" class="form-control" placeholder="Heading" required></asp:TextBox></h3>
<h3><asp:TextBox ID="TextBox2" runat="server" class="form-control" placeholder="sub stream name"  required></asp:TextBox></h3>
<asp:TextBox ID="TextBox3" runat="server" class="form-control" TextMode="MultiLine" placeholder="description" required></asp:TextBox><br />

								<h3><asp:TextBox ID="TextBox4" runat="server" class="form-control" placeholder="sub stream name"  required></asp:TextBox></h3>
<asp:TextBox ID="TextBox5" runat="server" class="form-control" TextMode="MultiLine" placeholder="description" required></asp:TextBox><br>

								<h3><asp:TextBox ID="TextBox6" runat="server" class="form-control" placeholder="sub stream name"  required></asp:TextBox></h3>
<asp:TextBox ID="TextBox7" runat="server"  class="form-control" TextMode="MultiLine" placeholder="description" required></asp:TextBox><br />

								<h3><asp:TextBox ID="TextBox8" runat="server" class="form-control" placeholder="sub stream name"  required></asp:TextBox></h3>
<asp:TextBox ID="TextBox9" runat="server"  class="form-control"  TextMode="MultiLine" placeholder="description"  required></asp:TextBox><br />
								
			
							<asp:Button ID="Button2" runat="server" Text="Submit"  class="btn btn-primary" OnClick="Button2_Click" />
							</div>
						</div>
					</div>
				</div>
				
            </div>
			  </div>
	</div>


</asp:Content>
