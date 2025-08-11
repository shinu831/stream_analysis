<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_result.aspx.cs" Inherits="stream_analysis.user.WebForm11" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

      
     <!--**********************************
            Content body start
        ***********************************-->
        <div class="content-body">
            <div class="container-fluid">
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4>Hi, welcome back!</h4>
                        </div>
                    </div>
                   
                </div>
                <!-- row -->
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title">Result Section</h4>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table id="example" class="display" style="min-width: 845px">
                                        <thead>
                                            <tr>
                                                <th>#</th>
                                                <th>Name</th>
                                                <th>Category</th>
                                                <th>Date</th>
                                                <th>Mark</th>
                                                <th>Potential</th>
                                                <th>Status</th>
                                            </tr>
                                        </thead>
                                        <tbody>

                                                                                        											<asp:Repeater ID="Repeater1" runat="server">
												<HeaderTemplate>
												
												</HeaderTemplate>
												<ItemTemplate>
															<tr>
				<td><a href="rslt_detail.aspx?a=<%# Eval("#") %>"><%# Eval("#") %></a>  </td>
				<td><%# Eval("Uname") %></td>
				<td><%# Eval("Category") %></td>
				<td><%# Eval("Date") %></td>
				<td><%# Eval("Test Mark") %>(Out of <%# Eval("Total Mark") %>)</td>
				<td><%# Eval("Potential") %></td>
				<td>
					<%# Eval("Status").ToString() == "0" ? "<span class='badge light badge-danger'><i class='fa fa-circle text-danger me-1'></i>Not Recommended</span>" : "<span class='badge light badge-success'><i class='fa fa-circle text-success me-1'></i>Recommended</span>" %>


				</td>
</tr>
												</ItemTemplate>
											</asp:Repeater>

                                         
                                           
                                        </tbody>
                                    
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
            </div>

                <div class="row">
					<div class="col-xl-12 col-xxl-12 col-sm-12">
						<div class="widget-stat card bg-primary">
							<div class="card-body">
								<div class="media">
									<span class="me-3">
										<i class="la la-users"></i>
									</span>
									<div class="media-body text-white">
										<p class="mb-1">In our finding best stream for your future is</p>
										<h3 class="text-white">
                                            <asp:Label ID="lbl_strm" Font-Size="X-Large" runat="server" Text=""></asp:Label>
										</h3>
                                        <p class="mb-3">You have well awareness about this stream,for more details <asp:LinkButton ID="lnk_sub" runat="server" ForeColor="OrangeRed">click here</asp:LinkButton></p>
										
									</div>
								</div>
							</div>
						</div>
                    </div>
               </div>
        </div>
        <!--**********************************
            Content body end
        ***********************************-->
    
</asp:Content>
