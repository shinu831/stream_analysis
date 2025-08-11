<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="WebForm15.aspx.cs" Inherits="stream_analysis.user.WebForm15" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                              <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">
	    
             

  <title>Suggested Stream</title>
  <style>
    .result-container {
      max-width: 700px;
      margin: 0 auto;
      background: #ffffff;
      padding: 40px;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
      text-align: center;
    }

    .result-container h1 {
      font-size: 28px;
      color: #333;
      margin-bottom: 20px;
    }

    .stream-box {
      font-size: 24px;
      padding: 20px;
      margin: 20px auto;
      background-color: #007bff;
      color: white;
      border-radius: 10px;
      display: inline-block;
    }

    .details {
      margin-top: 30px;
      font-size: 16px;
      color: #444;
      text-align: left;
    }

    .btn-container {
      margin-top: 40px;
    }

    .btn-container a {
      text-decoration: none;
      background-color: #28a745;
      color: white;
      padding: 12px 24px;
      border-radius: 8px;
      font-size: 16px;
      margin: 0 10px;
    }

    .btn-container a:hover {
      background-color: #218838;
    }
  </style>

<body>

  <div class="result-container">
    <h1>🎓 Your Suggested Stream</h1>
    <div class="stream-box">
      <strong>Science</strong>
    </div>

    <div class="details">
      <p><strong>Why?</strong></p>
      <ul>
        <li>You showed strong analytical and logical thinking skills.</li>
        <li>You expressed interest in technology, research, or medicine.</li>
        <li>Your preferred environment is structured and research-focused.</li>
      </ul>

      <p><strong>Top Career Paths:</strong></p>
      <ul>
        <li>👩‍⚕️ Doctor</li>
        <li>🧪 Scientist</li>
        <li>👨‍💻 Software Engineer</li>
        <li>🚀 Aerospace Engineer</li>
      </ul>
    </div>

    <div class="btn-container">
      <a href="career-options.html">Explore Careers</a>
      <a href="retake_quiz.aspx">Retake Test</a>
    </div>
  </div>

</asp:Content>
