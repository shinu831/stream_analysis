<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_commerce.aspx.cs" Inherits="stream_analysis.user.WebForm13" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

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
                     <div class="table-responsive text-nowrap">
                        <asp:GridView ID="GridView1" runat="server" class="table table-hover display my-0 bg-white text-dark" ></asp:GridView>
                         </div>
                        </div>
                    </div>
                </div>
        </div>
</asp:Content>
