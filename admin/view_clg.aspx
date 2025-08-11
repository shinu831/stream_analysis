<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="view_clg.aspx.cs" Inherits="stream_analysis.admin.WebForm46" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

               <div class="content-body">
       <!-- row -->
       <div class="container-fluid">
		    
           <div class="row page-titles mx-0">
               <div class="col-sm-6 p-md-0">
                   <div class="welcome-text">
                       <h4> Guides</h4>
                   </div>
               </div>
               <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                   <ol class="breadcrumb">
                       
                       <li class="breadcrumb-item"><a href="javascript:void(0);">College</a></li>
                   </ol>
               </div>
           </div>
		
		<div class="row">
			<div class="col-xl-12 col-xxl-12 col-sm-12">
                   <div class="card bg-primary-bg-subtle">
                       <div class="card-header">
						<h5 class="card-title">Guides</h5>
					</div>
					<div class="card-body">

                        <asp:GridView ID="GridView1" runat="server"  class="table table-striped table-hover table-hover my-0" OnRowCommand="GridView1_RowCommand">
                            <Columns>
                                <asp:ButtonField CommandName="del" Text="Delete">
                                <ControlStyle ForeColor="#CC0000" />
                                </asp:ButtonField>
                                <asp:ButtonField CommandName="upd" Text="Update">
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
