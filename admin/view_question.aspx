<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="view_question.aspx.cs" Inherits="stream_analysis.admin.WebForm19" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

               <div class="content-body">
            <!-- row -->
            <div class="container-fluid">
				    
                <div class="row page-titles mx-0">
                    <div class="col-sm-6 p-md-0">
                        <div class="welcome-text">
                            <h4>View Questions</h4>
                        </div>
                    </div>
                    <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                        <ol class="breadcrumb">
                            
                            <li class="breadcrumb-item"><a href="javascript:void(0);">Questions</a></li>
                            <li class="breadcrumb-item active"><a href="add_question.aspx">Add Questions</a></li>
                        </ol>
                    </div>
                </div>
				
				   
        <asp:GridView ID="GridView1" runat="server" class="table table-striped table-hover table-hover display my-0 bg-white text-dark" OnRowCommand="GridView1_RowCommand" >
            <Columns>
                <asp:ButtonField CommandName="del" Text="DELETE">
                <ControlStyle ForeColor="#CC0000" />
                </asp:ButtonField>
                <asp:ButtonField CommandName="upd" Text="UPDATE">
                <ControlStyle ForeColor="#006600" />
                </asp:ButtonField>
            </Columns>
            
                </asp:GridView>                               					
            </div>
       </div>
    

</asp:Content>
