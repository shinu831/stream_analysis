<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="clg_department.aspx.cs" Inherits="stream_analysis.admin.WebForm44" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


       <div class="content-body bg-secondary-subtle">
       <!-- row -->
       <div class="container-fluid bg-primary-bg-subtle">
		    
           <div class="row page-titles mx-0">
               <div class="col-sm-6 p-md-0">
                   <div class="welcome-text">
                       <h4> Guides</h4>
                   </div>
               </div>
               <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                   <ol class="breadcrumb">
                       
                       <li class="breadcrumb-item"><a href="javascript:void(0);">College Department</a></li>
                   </ol>
               </div>
           </div>
		
		<div class="row">
			<div class="col-xl-12 col-xxl-12 col-sm-12">
                   <div class="card bg-primary-bg-subtle">
                       <div class="card-header">
						<h5 class="card-title">College</h5>
					</div>
					<div class="card-body">
                           <form action="#" method="post">
							<div class="row">
								
								<div class="col-sm-6">
									<div class="form-group">
										<label for="g_name" class="form-label">Sub Stream Id</label>
										<asp:TextBox ID="txt_id" runat="server"  type="text" class="form-control" required></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter college id" ForeColor="red" ControlToValidate="txt_id"></asp:RequiredFieldValidator>
									</div>
								</div>
  										<div class="col-lg-12 col-md-12 col-sm-12">
                                              <asp:Button ID="Button3" runat="server" Text="Add" class="btn btn-primary" OnClick="Button3_Click1"/>
											<asp:Button ID="Button2" runat="server" Text="Cancel"  class="btn btn-danger light"/>

  </div>
                              
 </div>
                               </form>
                        </div>
                       </div>
                </div>
            </div>
           </div>
           
                                 
  </div>

</asp:Content>


