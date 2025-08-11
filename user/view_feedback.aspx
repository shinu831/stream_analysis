<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="view_feedback.aspx.cs" Inherits="stream_analysis.user.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Feedback View</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                    <div class="content-body">
            <div class="container-fluid">    
     
    <style>
        .feedback-card {
            margin-bottom: 20px;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }
        .feedback-header {
            background-color: #f8f9fa;
            border-radius: 15px 15px 0 0;
            padding: 15px;
            font-weight: bold;
        }
        .feedback-body {
            padding: 15px;
        }
        .feedback-footer {
            background-color: #f1f3f5;
            border-radius: 0 0 15px 15px;
            padding: 10px 15px;
            color: #6c757d;
            font-size: 14px;
        }
    </style>
                <asp:Repeater ID="Repeater1" runat="server">
                    <ItemTemplate>
<div class="container mt-5">
    <div class="feedback-card card">
        <div class="feedback-header">
            <%# Eval("Name") %>
        </div>
        <div class="feedback-body">
            <p><strong>User Name:</strong> 
                <%# Eval("Email") %>
            </p>
            <p><strong>Comment:</strong>
                <%# Eval("Comments") %>
                </p>
        </div>
        <div class="feedback-footer">
            Submitted on:<%# Eval("Date") %>
        </div>
    </div>
   
</div>
                        </ItemTemplate>
                    </asp:Repeater>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
    </div>
  </div>
</asp:Content>
