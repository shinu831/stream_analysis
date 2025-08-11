<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_science.aspx.cs" Inherits="stream_analysis.user.WebForm10" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

              <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">
	    
              <div class="row page-titles mx-0" style="width:97%">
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
					<div class="card-lg-12" >
						
							
						
							<ul class="list-group list-group-flush">
								<li class="list-group-item  px-0 justify-content-between">
                                                            <div class="table-responsive text-nowrap">

									<asp:GridView ID="GridView1" runat="server" class="table table-hover display my-0 bg-white text-dark">
                                       
                                    </asp:GridView>
	</div>
					</div>
				</div>

</asp:Content>
