<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="add_guides.aspx.cs" Inherits="stream_analysis.admin.WebForm45" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

       <div class="content-body">
       <!-- row -->
       <div class="container-fluid">
		    
           <div class="row page-titles mx-0">
               <div class="col-sm-6 p-md-0">
                   <div class="welcome-text">
                       <h4> Guides</h4>
                   </div>
               </div>
               <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                   <ol class="breadcrumb">
                       
                       <li class="breadcrumb-item"><a href="javascript:void(0);">Guides</a></li>
                   </ol>
               </div>
           </div>
		
		<div class="row">
			<div class="col-xl-12 col-xxl-12 col-sm-12">
                   <div class="card bg-primary-bg-subtle">
                       <div class="card-header">
						<h5 class="card-title">Add Guide</h5>
					</div>
					<div class="card-body">
                           <form action="#" method="post">
							<div class="row">
								
								<div class="col-sm-6">
									<div class="form-group">
										<label for="g_name" class="form-label">Guide Name</label>
										<asp:TextBox ID="txt_name" runat="server" placeholder="Enter Guide Name" type="text" class="form-control" required></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Guide Name" ForeColor="red" ControlToValidate="txt_name"></asp:RequiredFieldValidator>
									</div>
								</div>

                                 <div class="col-sm-6">
 <div class="form-group">
   <label for="quali" class="form-label">Qualification </label>
      <asp:TextBox ID="txt_quali" runat="server" placeholder="Enter Qualification " type="text" class="form-control" required></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidato2" runat="server" ErrorMessage="Please Enter Your Address" ForeColor="red" ControlToValidate="txt_quali"></asp:RequiredFieldValidator>

 </div>
 </div>
								<div class="col-sm-6">
		                          <div class="form-group">
					               	<label for="g_mobile" class="form-label">Mobile </label>
						             <asp:TextBox ID="txt_num" runat="server" placeholder="Enter Mobile Number" type="text" class="form-control" required></asp:TextBox>
                                   <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter Mobile Number" ForeColor="red" ControlToValidate="txt_num"></asp:RequiredFieldValidator>
                                      <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="pls enter valid number" ControlToValidate="txt_num" ForeColor="Red" ValidationExpression="^(0|\+91)?[789]\d{9}$"></asp:RegularExpressionValidator>

		                           </div>
                                    </div>

                                <div class="form-group">
  <label for="email" class="form-label">Email </label>
     <asp:TextBox ID="txt_mail" runat="server" placeholder="Enter Mail " type="text" class="form-control" TextMode="Email" required></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter Email" ForeColor="red" ControlToValidate="txt_mail"></asp:RequiredFieldValidator>
         <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Enter valid email" ControlToValidate="txt_mail" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>


</div>
                                 
                                 <div class="col-sm-6">
                                  <div class="form-group">
                                    <label for="email" class="form-label"></label>
                                       <asp:TextBox ID="txt_strm" runat="server"  type="text" class="form-control" Visible="False" required></asp:TextBox>
<%--                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Enter Stream" ForeColor="red" ControlToValidate="txt_strm"></asp:RequiredFieldValidator>--%>

                                  </div>
                                  </div>
									 <div class="col-sm-6">
                                  <div class="form-group">
  <label for="clg" class="form-label"> </label>
     <asp:TextBox ID="txt_clg_id" runat="server"  type="text" class="form-control" Visible="False" required></asp:TextBox>
<%--  <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="enter id" ForeColor="red" ControlToValidate="txt_clg_id"></asp:RequiredFieldValidator>--%>

</div>
  </div>
                              
                                <div class="col-sm-6">
<div class="form-group">
  <label for="quali" class="form-label">Stream Name </label>
     <asp:TextBox ID="txt_strem" runat="server" placeholder="Enter Stream " type="text" class="form-control" required></asp:TextBox>
                                   <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Please Enter Your Address" ForeColor="red" ControlToValidate="txt_strem"></asp:RequiredFieldValidator>

</div>
</div>
 
                                 
  </div>

                                

                 <div class="col-lg-12 col-md-12 col-sm-12">
                     <asp:Button ID="Button3" runat="server" Text="Submit" class="btn btn-primary" OnClick="Button3_Click" />
                     <asp:Button ID="Button1" runat="server" Text="Cancel" class="btn btn-danger light" OnClick="Button1_Click"/>
                     
</div>
       </div>
                       </div>
                </div>
            </div>
           </div>
       </div>

</asp:Content>
