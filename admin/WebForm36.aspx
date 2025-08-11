<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="WebForm36.aspx.cs" Inherits="stream_analysis.admin.WebForm36" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <div class="content-body text-bg-light bg-dark-subtle" >
     <!-- row -->
     <div class="container-fluid">
    
         <div class="row page-titles mx-0" style="width:100%">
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
<%--	<div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">--%>
		<div class="card" style="width:99%">
		<center> <img src="images\courses\images%20(1).jpg"  style=" width:94%"/></center>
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
                                <a class="btn tp-btn btn-warning"  href="about_diploma.aspx">More</a>                              
								<a class="btn tp-btn btn-secondary" href="add_stream.aspx">Add</a>
                             <center>  <a class="btn tp-btn btn-success"   href="view_stream.aspx">View</a></center> 
                                   </div>
			
		
	
<%--	<div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">--%>
		<%--<div class="card">--%>
		<center><img src="images\courses\new%20commerce.jpg"  style=" width:95%"/> </center>
<%--			<div class="card-body">--%>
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
 <a class="btn tp-btn btn-warning"  href="about_diploma.aspx">More</a>                              
 <a class="btn tp-btn btn-secondary" href="add_stream.aspx">Add</a>
<center> <a class="btn tp-btn btn-success" href="view_stream.aspx">View</a></center>
    </div>			<%--</div>--%>
		</div>
	
<%--	<div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">--%>
<%--		<div class="card">--%>
		<center>	<img src="images\courses\humaniti.jpg"  style="width:90%" /> </center>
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
 <a class="btn tp-btn btn-warning"  href="about_diploma.aspx">More</a>                              
	   <a class="btn tp-btn btn-secondary" href="add_stream.aspx">Add</a>
 <center><a class="btn tp-btn btn-success" href="view_stream.aspx">View</a></center>
           </div>		
			</div>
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

</asp:Content>
