<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_main_stream.aspx.cs" Inherits="stream_analysis.user.WebForm30" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4> main streams</h4>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                            
                            <li class="breadcrumb-item"><a href="">Main Stream</a></li>
                        </ol>
                    </div>
                </div>
                <div class="row">
                <asp:Repeater ID="Repeater1" runat="server">
                    <ItemTemplate>
                        <div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">
						<div class="card">
							<img src='../mainstr/<%# Eval("Image") %>'  class="img-fluid rounded-top" alt="">

							<div class="card-body">
<%--<h4><a href="view_sub_stream.aspx?a=" + <%# Eval("#") %>'> <%# Eval("Stream Name") %></a></h4>--%>
                                <h3>
  <a href='<%# "view_sub_stream.aspx?a=" + Eval("Stream Name") %>'>   <%# Eval("Stream Name") %></a></h3>



                                <h4>


								<p><h5><%# Eval("Description") %></h5></p>
                                            <div class="row">
                                                <div class="card-footer text-center">
                              <a class="btn btn-primary btn-sm " href="../exams/start_eaxam.aspx?a=<%# Eval("Stream Name") %>"  style="width:40%">Start Exam</a>
</div>
                </div>
            

							</div>
						</div>
					</div>

                    </ItemTemplate>
                </asp:Repeater>
                    </div>

                  <!-- Start Exam Button below the repeater -->
<%--				<div class="row">
					<div class="col-xl-12 col-xxl-12 col-sm-12">
                        <div class="card">
                            <div class="card-header">
								<h5 class="card-title">Main Stream</h5>
							</div>
							<div class="card-body">--%>

<%--                                <asp:GridView ID="GridView1" runat="server"  class="table table-hover my-0" OnRowCommand="GridView1_RowCommand">--%>
                                    <Columns>
                                        <asp:ButtonField Text="View Sub Stream">
                                        <ControlStyle ForeColor="#0000CC" />
                                        </asp:ButtonField>
                                    </Columns>
                                </asp:GridView>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                </div>
    
</asp:Content>
