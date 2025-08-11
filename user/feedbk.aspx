<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="feedbk.aspx.cs" Inherits="stream_analysis.user.WebForm40" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


         <title>Simple Feedback Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f7fa;
            font-family: Arial, sans-serif;
        }
        .feedback-form {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        .feedback-title {
            text-align: center;
            font-weight: bold;
            color: #007bff;
            margin-bottom: 20px;
            font-size: 1.5em;
        }
        .form-control {
            margin-bottom: 20px;
            border-radius: 8px;
        }
        .submit-btn {
            width: 100%;
            background-color: #007bff;
            color: #fff;
            font-weight: bold;
            padding: 10px;
            border: none;
            border-radius: 8px;
            transition: background-color 0.3s;
        }
        .submit-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<div class="feedback-form" style="margin-top:8%"  >
    <div class="feedback-title">📝 Feedback Form</div>
    
    <asp:TextBox ID="txt_name" runat="server" class="form-control" placeholder="👤 Name"></asp:TextBox>
   <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter your name" ForeColor="red" ControlToValidate="txt_name"></asp:RequiredFieldValidator>
    <asp:TextBox ID="txt_email" runat="server" class="form-control" placeholder="✉️ Email" ReadOnly="true"></asp:TextBox>

    <asp:TextBox ID="txt_date" runat="server" class="form-control"   ReadOnly="true"></asp:TextBox>
<%-- <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="* Required" ForeColor="Red" ControlToValidate="txt_date"  />
        <asp:RangeValidator ID="RangeValidator1" runat="server" Type="Date" ErrorMessage="* Invalid date" ForeColor="Red" ControlToValidate="txt_date" Display="Dynamic" />--%>



    <asp:TextBox ID="txt_time" runat="server" class="form-control"  placeholder="🕒 Time"  ReadOnly="true"></asp:TextBox>


    <asp:TextBox ID="txt_cmmnt" runat="server" class="form-control"  placeholder="💬 Comment" TextMode="MultiLine" Rows="6" Columns="60"></asp:TextBox>
       <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Comment is required" ForeColor="red" ControlToValidate="txt_cmmnt"></asp:RequiredFieldValidator><br /><br />

<%--    <asp:TextBox ID="TextBox1" runat="server" class="form-control" ></asp:TextBox>--%>
    <asp:Button ID="btn_sub" runat="server" Text="Submit" CssClass="btn btn-primary" OnClick="btn_sub_Click" />
    <asp:Button ID="Button1" runat="server" Text="Cancel" class="btn btn-danger" OnClick="Button1_Click"/>
</div>

</body>
</asp:Content>


