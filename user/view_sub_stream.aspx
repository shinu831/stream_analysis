<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_sub_stream.aspx.cs" Inherits="stream_analysis.user.WebForm31" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4> Sub streams</h4>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="javascript: history.go(-1)">Main Streams</a></li>
                            <li class="breadcrumb-item"><a href="javascript:void(0);">Sub Streams</a></li>
                        </ol>
                    </div>
                </div>
				
				<div class="row">
                    <asp:Repeater ID="Repeater1" runat="server">
                        <ItemTemplate>
                            <div class="col-xl-3 col-xxl-4 col-lg-4 col-md-6 col-sm-6">
						<div class="card">
<%--							<img class="img-fluid rounded-top" src="images\courses\pic5.jpg"  alt="">--%>
                            <img src='../mainstr/<%# Eval("Image") %>'  class="img-fluid rounded-top" alt="">
							<div class="card-body">
<%--								<h4><%# Eval("Sub Stream Name") %></h4>--%>
                                 <h4> <a href='<%# "course_details.aspx?a=" + Eval("sub Stream Name") %>'>  <%# Eval("Sub Stream Name") %></a></h4> 
                                    


								<p><%# Eval("Description") %></p>
<%--                             <center><a class="btn btn-primary btn-sm" href="accountancy.aspx"  style="width:40%">View more details</a></center> --%>
							</div>
						</div>
					</div>
                        </ItemTemplate>
                    </asp:Repeater>
					<%--<div class="col-xl-12 col-xxl-12 col-sm-12">
                        <div class="card">
                            <div class="card-header">
								<h5 class="card-title">Sub Stream</h5>
							</div>
							<div class="card-body">--%>

<%--                                <asp:GridView ID="GridView1" runat="server"  class="table table-hover my-0"></asp:GridView>--%>

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                    </div>
    
</asp:Content>
