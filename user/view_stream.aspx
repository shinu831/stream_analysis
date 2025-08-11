<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_stream.aspx.cs" Inherits="stream_analysis.user.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                 <div class="content-body">
  <!-- row -->
  <div class="container-fluid bg-dark-subtle">
    
      <div class="row page-titles mx-0">
          <div class="col-sm-6 p-md-0">
              <div class="welcome-text">
                  <h4>All Stream</h4>
              </div>
          </div>
          <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
              <ol class="breadcrumb">
                  
                  <li class="breadcrumb-item"><a href="javascript:void(0);">Streams</a></li>
              </ol>
          </div>

      </div>

<div class="row">
	<div class="col-lg-12">
		<ul class="nav nav-pills mb-3">
			<li class="nav-item"><a href="#list-view" data-bs-toggle="tab" class="nav-link me-1 show active">List View</a></li>
		</ul>
	</div>




	<div class="col-lg-12">
		<div class="row tab-content">
			<div id="list-view" class="tab-pane fade active show col-lg-12">
				<div class="card">
					<div class="card-header">
						<h4 class="card-title">All Stream </h4>
					</div>
					<div class="card-body">
						<div class="table-responsive">
                              <asp:GridView ID="GridView1" runat="server" class="table table-hover my-0" ></asp:GridView>       
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
	</div>
</asp:Content>
