<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="diff_stream.aspx.cs" Inherits="stream_analysis.user.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                <div class="content-body text-bg-light" >
     <!-- row -->
     <div class="container-fluid">
    
         <div class="row page-titles mx-0">
             <div class="col-sm-6 p-md-0">
                 <div class="welcome-text">
                     <h4>Main Streams</h4>
                 </div>
             </div>
             <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                 <ol class="breadcrumb">
                     
                     <li class="breadcrumb-item"><a href="category.aspx">Category</a></li>
                     <li class="breadcrumb-item active"><a href="javascript:void(0);">Streams</a></li>
                 </ol>
             </div>
         </div>

<div class="row">
	<div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">
		<div class="card">
			<img src="images\courses\bio.jpg" />
			<div class="card-body">
				<h4>Science</h4>
				<ul class="list-group mb-3 list-group-flush">
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span class="mb-0">Start  :</span><strong>01 january 2024</strong></li>
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span class="mb-0">college :</span><strong>Nattika SN </strong></li>
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span><i class="fa fa-graduation-cap text-primary me-2"></i>Student</span><strong>+120</strong></li>
					
				     </ul>
                               <div class="card-body">
                             <center>  <a class="btn tp-btn btn-warning"  href="view_science.aspx">More</a></center>                         
                                   </div>
			</div>
		</div>
	</div>
	<div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">
		<div class="card">
			<img src="images\courses\commerce.jpg" alt="" style="height:27%"/> 
			<div class="card-body">
				<h4>Commerce</h4>
				<ul class="list-group mb-3 list-group-flush">
				<li class="list-group-item px-0 d-flex justify-content-between"></li>
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span class="mb-0">Start :</span><strong>12 Months</strong></li>
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span class="mb-0">College :</span><strong>St.teresa</strong></li>
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span><i class="fa fa-graduation-cap text-primary me-2"></i>Student</span><strong>+120</strong></li>
				</ul>
<div class="card-body">
<center> <a class="btn tp-btn btn-info"  href="view_commerce.aspx">More</a> </center>                             
    </div>			</div>
		</div>
	</div>
	<div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">
		<div class="card">
			<img src="images\courses\arts.jpg" style="height:27%"/> 
			<div class="card-body">
				<h4>Humanities/Arts</h4>
				<ul class="list-group mb-3 list-group-flush">
					<li class="list-group-item px-0 border-top-0 d-flex justify-content-between"></li>
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span class="mb-0">Start :</span><strong>12 Months</strong></li>
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span class="mb-0">College :</span><strong>Keralavarma</strong></li>
					<li class="list-group-item px-0 d-flex justify-content-between">
						<span><i class="fa fa-graduation-cap text-primary me-2"></i>Student</span><strong>+120</strong></li>
				</ul>
<div class="card-body">
<center> <a class="btn tp-btn btn-success"  href="view_human.aspx">More</a> </center>                             
           </div>		
			</div>
			</div>
		</div>
	<!--**********************************
    Footer start
***********************************-->
<div class="container-fluid bg-footer" style="margin-left:35%">   
	<div class="copyright">
        <p> stream analysis for carrier choice  2025</p>
    </div>
</div>
<!--**********************************
    Footer end
***********************************-->
</div>
	</div>
</asp:Content>
