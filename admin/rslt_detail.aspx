<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="rslt_detail.aspx.cs" Inherits="stream_analysis.admin.WebForm40" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                        <style>
        .card-custom {
            border-radius: 20px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        .form-label-custom {
            font-weight: 600;
            font-size: 1rem;
        }
        .form-control-custom {
            border-radius: 10px;
        }
        .page-title {
            font-weight: 700;
            font-size: 2rem;
            color: #3c3c3c;
            margin-bottom: 20px;
        }
        .content-body {
            padding-top: 30px;
            padding-bottom: 30px;
            background: #f5f7fa;
        }
    </style>


<div class="content-body">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">

                <div class="card card-custom bg-white shadow p-4">
                    <div class="card-body">
                        <h2 class="text-center page-title">📄 Detailed Result Information</h2>

                        <asp:Label ID="lblMessage" runat="server" Text="" CssClass="text-danger text-center d-block mb-3"></asp:Label>

                        <div class="row mb-3">
                            <label class="col-sm-4 col-form-label form-label-custom">👤 User Name</label>
                            <div class="col-sm-8">
                                <asp:TextBox ID="txt_name" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
                            </div>
                        </div>
                         <div class="row mb-3">
     <label class="col-sm-4 col-form-label form-label-custom">👤 User Id</label>
     <div class="col-sm-8">
         <asp:TextBox ID="txt_uid" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
     </div>
 </div>

                        <div class="row mb-3">
                            <label class="col-sm-4 col-form-label form-label-custom">📚 Category</label>
                            <div class="col-sm-8">
                                <asp:TextBox ID="txt_cat" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <label class="col-sm-4 col-form-label form-label-custom">📝 Total Mark</label>
                            <div class="col-sm-8">
                                <asp:TextBox ID="txt_total_mark" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <label class="col-sm-4 col-form-label form-label-custom">✅ Test Attended Mark</label>
                            <div class="col-sm-8">
                                <asp:TextBox ID="txt_test_mark" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
                            </div>
                        </div>

                         <div class="row mb-3">
     <label class="col-sm-4 col-form-label form-label-custom">📅 Date</label>
     <div class="col-sm-8">
         <asp:TextBox ID="txt_date" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
     </div>
 </div>
                         <div class="row mb-3">
     <label class="col-sm-4 col-form-label form-label-custom">🕒 Time</label>
     <div class="col-sm-8">
         <asp:TextBox ID="txt_time" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
     </div>
 </div>

                        <div class="row mb-3">
                            <label class="col-sm-4 col-form-label form-label-custom">🔗 Stream</label>
                            <div class="col-sm-8">
                                <asp:TextBox ID="txt_stream" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row mb-3">
                            <label class="col-sm-4 col-form-label form-label-custom">📈 Percentage</label>
                            <div class="col-sm-8">
                                <asp:TextBox ID="txt_per" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
                            </div>
                        </div>

                          <div class="row mb-3">
      <label class="col-sm-4 col-form-label form-label-custom">⏳ Status</label>
      <div class="col-sm-8">
          <asp:TextBox ID="txt_status" runat="server" CssClass="form-control form-control-custom" ReadOnly="true"></asp:TextBox>
      </div>
  </div>
                 
                          <div class="text-center">
                            <asp:Button ID="Button1" runat="server" Text="Submit"  CssClass="btn btn-primary rounded-pill px-4" OnClick="Button1_Click"/>
                          </div>
                      
                  </div>
              </div>
          </div>
      </div>
                </div>
                    </div>
</asp:Content>
