<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="add_question.aspx.cs" Inherits="stream_analysis.admin.WebForm26" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">




                                     <div class="content-body">
   <!-- row -->
   <div class="container-fluid ">
	    
            
    <div class="container mt-5">
    <h2 class="text-center mb-4">Add New Question</h2>
    <div class="card shadow p-4 rounded">
       <%-- <div class="form-group mb-3">
            <label>Branch</label>
            <asp:TextBox ID="txt_branch" runat="server" CssClass="form-control" />
       <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter Branch Name" ControlToValidate="txt_branch" ForeColor="Red"></asp:RequiredFieldValidator><br />
            </div>--%>
                        
 <div class="form-group mb-3">
     <label>Category</label>
     <asp:DropDownList ID="drop" runat="server" CssClass="form-control">
         <asp:ListItem>Science</asp:ListItem>
         <asp:ListItem>Commerce</asp:ListItem>
         <asp:ListItem>Humanities</asp:ListItem>
          <asp:ListItem>Medicine</asp:ListItem>
          <asp:ListItem>Engineering</asp:ListItem>
          <asp:ListItem>Business and Management</asp:ListItem>
     </asp:DropDownList>
 </div>

        <div class="form-group mb-3">
            <label>Question Number</label>
            <asp:TextBox ID="q_num" runat="server" CssClass="form-control" />
        </div>
              <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Valid Question Number" ControlToValidate="q_num" ForeColor="Red"></asp:RequiredFieldValidator><br /><br />

                       
        <div class="form-group mb-3">
            <label>Question</label>
            <asp:TextBox ID="txt_question" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
        </div>
     <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="Invalid Area" ControlToValidate="txt_question" ForeColor="Red"></asp:RequiredFieldValidator><br />


        <div class="form-group mb-2">
            <label>Option 1</label>
            <asp:TextBox ID="option1" runat="server" CssClass="form-control" />
                     <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter Options" ControlToValidate="option1" ForeColor="Red"></asp:RequiredFieldValidator><br />
            </div>

        <div class="form-group mb-2">
            <label>Option 2</label>
            <asp:TextBox ID="option2" runat="server" CssClass="form-control" />
          <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter Options" ControlToValidate="option2" ForeColor="Red"></asp:RequiredFieldValidator><br />
            </div>

        <div class="form-group mb-2">
            <label>Option 3</label>
            <asp:TextBox ID="option3" runat="server" CssClass="form-control" />
           <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Enter Options" ControlToValidate="option3" ForeColor="Red"></asp:RequiredFieldValidator><br />
        </div>

        <div class="form-group mb-2">
            <label>Option 4</label>
            <asp:TextBox ID="option4" runat="server" CssClass="form-control" />
              <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Enter Options" ControlToValidate="option4" ForeColor="Red"></asp:RequiredFieldValidator><br />
             </div>

        <div class="form-group mb-3">
            <label>Answer</label>
            <asp:TextBox ID="txt_answ" runat="server" CssClass="form-control" />
  <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Enter Valid Answer" ControlToValidate="txt_answ" ForeColor="Red"></asp:RequiredFieldValidator><br />
</div>




<%--        <div class="form-group mb-4">
            <label>r_id</label>
            <asp:TextBox ID="txt_id" runat="server" CssClass="form-control" />
        
  <center> <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="Invalid Area" ControlToValidate="txt_id" ForeColor="Red"></asp:RequiredFieldValidator></center><br />
</div>--%>
    
         <center> <asp:Button ID="btn_add" runat="server" class="btn btn-primary" Text="Add Question" OnClick="btn_add_Click"/>
            <asp:Button ID="Button1" runat="server" Text="Cancel"  class="btn btn-danger light" OnClick="Button1_Click" /></center>
        <center>
            </center>
      
        </div>
</div>
       </div>
                                         </div>
    
	


</asp:Content>
