<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="view_sub_stream.aspx.cs" Inherits="stream_analysis.admin.WebForm49" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                    <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4> Sub stream</h4>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                       
                    </div>
                </div>
				
				<div class="row">
					<div class="col-xl-12 col-xxl-12 col-sm-12">
                        <div class="card">
                            <div class="card-header">
								<h5 class="card-title">Sub Stream</h5>
							</div>
							<div class="card-body">
                                <asp:GridView ID="GridView1" runat="server" class="table table-striped table-hover table-hover my-0" OnRowCommand="GridView1_RowCommand">
                                    <Columns>
                                        <asp:ButtonField CommandName="del" Text="DELETE">
                                        <ControlStyle ForeColor="Maroon" />
                                        </asp:ButtonField>
                                        <asp:CommandField />
                                        <asp:ButtonField CommandName="upd" Text="UPDATE">
                                        <ControlStyle ForeColor="#006600" />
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
