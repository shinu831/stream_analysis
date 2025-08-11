<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_question.aspx.cs" Inherits="stream_analysis.user.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                <div class="content-body">
     <!-- row -->
     <div class="container-fluid">
			    
         <div class="row page-titles mx-0">
             <div class="col-sm-6 p-md-0">
                 <div class="welcome-text">
                     <h4> Questions</h4>
                 </div>
             </div>
             <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                 <ol class="breadcrumb">
                     
                     <li class="breadcrumb-item"><a href="javascript:void(0);">Questions</a></li>
                     <li class="breadcrumb-item active"><a href="add_question.aspx">Add Questions</a></li>
                 </ol>
             </div>
         </div>
			
			   
         <asp:GridView ID="GridView1" runat="server"  class="table table-hover display my-0 bg-white text-dark"></asp:GridView>
     </div>
</div>
</asp:Content>
