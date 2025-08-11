<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="view_results.aspx.cs" Inherits="stream_analysis.admin.WebForm25" %>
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
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                           <%-- <li class="breadcrumb-item"><a href="javascript:void(0)">Table</a></li>
                            <li class="breadcrumb-item active"><a href="javascript:void(0)">Datatable</a></li>--%>
                        </ol>
                    </div>
                </div>
                <!-- row -->
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title">Results</h4>
                            </div>
                            <div class="card-body">
                                <div class="table table-striped table-hover">
                                    <table id="example" class="table table-striped table-hover" style="min-width: 845px">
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
                                      <%--  <tfoot>

                                            										

                                            <tr>
                                                <th>Name</th>
                                                <th>Position</th>
                                                <th>Office</th>
                                                <th>Age</th>
                                                <th>Start date</th>
                                                <th>Salary</th>
                                            </tr>
                                        </tfoot>--%>
                                    </table>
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
