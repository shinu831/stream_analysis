<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="clg_card.aspx.cs" Inherits="stream_analysis.user.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
            <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4>Colleges</h4>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                            
                            <li class="breadcrumb-item"><a href="">Colleges</a></li>
                        </ol>
                    </div>
                </div>
                <div class="row">
                <asp:Repeater ID="Repeater1" runat="server">
                    <ItemTemplate>
                        <div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">
						<div class="card">
								<img src='../mainstr/<%# Eval("File Upload") %>'  class="img-fluid rounded-top" alt="">

							<div class="card-body">
                                <ul class="list-group mb-3 list-group-flush">
									<li class="list-group-item px-0 border-top-0 d-flex justify-content-between"><span class="mb-0">
<%--                                <h3><%# Eval("College Name") %></h3></span><br />--%>
                                          <a href='<%# "view_college.aspx?a=" + Eval("#") %>'> <h3>  <%# Eval("College Name") %></h3></a></h3></span><br />
									<li class="list-group-item px-0 border-top-0 d-flex justify-content-between"><span class="mb-0">
                            	<%# Eval("College Address") %></span><br />
                                   <li class="list-group-item px-0 border-top-0 d-flex justify-content-between"><span class="mb-0">
                               	<%# Eval("Phone Number") %></span><br />
                                   <li class="list-group-item px-0 border-top-0 d-flex justify-content-between"><span class="mb-0">
                                	<%# Eval("Email") %></span><br />
                                       </li>
                                    </ul>
                                            <div class="row">
<%--                              <a class="btn btn-primary btn-sm" href="../exams/start_eaxam.aspx?a= <%# Eval("Stream Name") %>"  style="width:30%">Start Exam</a>--%>

                </div>
            

							</div>
						</div>
					</div>

                    </ItemTemplate>
                </asp:Repeater>
                    </div>
			
			
</asp:Content>
