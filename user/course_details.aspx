<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="course_details.aspx.cs" Inherits="stream_analysis.user.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

      <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4>About Courses</h4>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                            
                            <li class="breadcrumb-item"><a href="javascript: history.go(-1)">Courses</a></li>
                            <li class="breadcrumb-item active"><a href="">About Courses</a></li>
                        </ol>
                    </div>
                </div>
				
				<div class="row">
					<div class="col-xl-3 col-xxl-4 col-lg-4">
						<div class="row">
							<div class="col-lg-12">
								<div class="card" style="margin-top:10%">
									<img class="img-fluid" <img src="images\avatar\Choosing-an-Oxford-course.jpg" />
									<div class="card-body">
										<h4 class="mb-0">For the things we have to learn before we can do them, we learn by doing them.</h4>
									</div>
								</div>
							</div>
							<div class="col-lg-12">
								<div class="card overflow-hidden">
									
									
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-9 col-xxl-8 col-lg-8">
						
								<h4 class="text-primary">Courses Information</h4>
						<div class="card">
								<ul class="list-group mb-3 mx-2 list-group-flush">
									<l>
										<asp:Repeater ID="Repeater1" runat="server">
											<ItemTemplate>
									<br>&nbsp	<%# Eval("description") %>
												</ItemTemplate>
</asp:Repeater>
									</l>
								</ul>
							</div>
						</div>
				</div>
				
            </div>
        </div>
</asp:Content>
