<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_guides.aspx.cs" Inherits="stream_analysis.user.WebForm33" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    

<%--					<div class="col-xl-3 col-xxl-4 col-lg-4">--%>
				<asp:Repeater ID="Repeater1" runat="server">
					<ItemTemplate>
						 <div class="row">
   <div class="col-lg-4">
     <div class="card mb-6">
       <div class="card-body text-center">
         <img src="images\avatar\360_F_626943533_jnSHy0TpLIi2CWfmnfkpCk4qlsbX5Mq1.jpg"  alt="avatar"
           class="rounded-circle img-fluid" style="width: 150px;">
         <h5 class="my-3">
									<ul class="list-group list-group-flush">
										<li class="list-group-item d-flex justify-content-between"><span class="mb-0">Phone Number</span> <strong class="text-muted">
											<%# Eval("Phone Number") %>
										      </strong></li>
										<li class="list-group-item d-flex justify-content-between"><span class="mb-0">Email</span> <strong class="text-muted">
											<%#Eval ("Email") %>
										      </strong></li>
								    	<li class="list-group-item d-flex justify-content-between"><span class="mb-0">Guide Name</span> <strong class="text-muted">
											<%# Eval("Guide Name") %> </strong></li>
									 <li class="list-group-item d-flex justify-content-between"><span class="mb-0">Qualification</span> <strong class="text-muted">
										 	<%# Eval("Qualification") %> </strong></li>
									</ul>
									</div>
								</div></div>
							 
							</div>
						</ItemTemplate>
					</asp:Repeater>
						</div>
				
								</div>
							</div>
							
	
    </asp:Content>
