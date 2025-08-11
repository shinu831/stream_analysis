<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_college.aspx.cs" Inherits="stream_analysis.user.WebForm34" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

	
           <div class="content-body">
       <div class="container-fluid">

		    	<div class="row">
					<asp:Repeater ID="Repeater1" runat="server">
				<ItemTemplate>
    <div class="row">
      <div class="col-lg-4">
        <div class="card mb-6">
          <div class="card-body text-center">
            <img src="images\avatar\360_F_626943533_jnSHy0TpLIi2CWfmnfkpCk4qlsbX5Mq1.jpg"  alt="avatar"
              class="rounded-circle img-fluid" style="width: 150px;">
            <h5 class="my-3">
			<%# Eval("Guide Name") %>
            </h5>
		<strong><asp:Label ID="Label7" runat="server" style="margin-left:2%"><h4>Qualification</h4></asp:Label></strong>
            <p class="text-muted mb-1">
            <%# Eval("Qualification") %>
            </p>
		<strong><asp:Label ID="Label2" runat="server" style="margin-left:2%"><h4>Phone Number</h4></asp:Label></strong>
            <p class="text-muted mb-4">
				<%# Eval("Mobile Number") %><br />
            </p>
           
          </div>
        </div>
       </div>
      
     
					<div class="col-xl-9 col-xxl-8 col-lg-8">
						<div class="card">
							<div class="card-body">
							<strong><asp:Label ID="Label5" runat="server" style="margin-left:2%"><h4>Stream Name</h4></asp:Label></strong>
							
									<%# Eval("Stream Name ") %><br />
							<strong><asp:Label ID="Label6" runat="server" style="margin-left:2%"><h4>Description</h4></asp:Label></strong>
									<%# Eval("Description") %><br />
							<strong><asp:Label ID="Label1" runat="server" style="margin-left:2%"><h4>Guide Name</h4></asp:Label></strong>
									<%# Eval("Guide Name") %><br />
							<%--<strong><asp:Label ID="Label2" runat="server" style="margin-left:2%"><h4>Qualification</h4></asp:Label></strong>
                                    <%# Eval("Qualification") %><br />--%>
							<%--<strong><asp:Label ID="Label3" runat="server" style="margin-left:2%"><h4>Phone Number</h4></asp:Label></strong>
							        <%# Eval("Mobile Number") %><br />--%>
							<strong><asp:Label ID="Label4" runat="server" style="margin-left:2%"><h4>Email Address</h4></asp:Label></strong>
			        				<%# Eval("Email Address") %><br />
									
									</ItemTemplate>
								</asp:Repeater>
							</div>
						</div>
					</div>
						 	
				
   </asp:Content>
