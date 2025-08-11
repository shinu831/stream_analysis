<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="strenth_weaknes.aspx.cs" Inherits="stream_analysis.user.WebForm17" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


                                  <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">
	    

    <head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Strengths & Weaknesses</title>
  <style>
/*    body {
      font-family: 'Segoe UI', sans-serif;
      background: #f4f6f9;
      margin: 0;
      padding: 40px;
    }
*/
    .sw-container {
      max-width: 900px;
      margin: 0 auto;
      background: #ffffff;
      padding: 40px;
      border-radius: 12px;
      box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
    }

    h2 {
      text-align: center;
      margin-bottom: 30px;
      font-size: 28px;
      color: #333;
    }

    .sw-grid {
      display: flex;
      flex-wrap: wrap;
      gap: 40px;
      justify-content: center;
    }

    .sw-box {
      flex: 1 1 400px;
      background-color: #f9f9f9;
      border-radius: 10px;
      padding: 20px 30px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
    }

    .sw-box h3 {
      font-size: 20px;
      color: #007bff;
      margin-bottom: 15px;
      border-bottom: 2px solid #e0e0e0;
      padding-bottom: 5px;
    }

    .sw-box ul {
      padding-left: 20px;
      color: #444;
    }

    .sw-box ul li {
      margin-bottom: 10px;
    }
  </style>
</head>
<body>

  <div class="sw-container">
    <h2>🔍 Strengths & Weaknesses</h2>

    <div class="sw-grid">
      <!-- Strengths -->
      <div class="sw-box">
        <h3>✅ Strengths</h3>
        <ul>
          <li>Strong analytical and logical thinking</li>
          <li>Good at problem-solving and research</li>
          <li>Highly motivated and curious to learn</li>
          <li>Ability to focus and work independently</li>
          <li>Organized and disciplined in tasks</li>
        </ul>
      </div>

      <!-- Weaknesses -->
      <div class="sw-box">
        <h3>⚠️ Weaknesses</h3>
        <ul>
          <li>May struggle in creative or abstract fields</li>
          <li>Sometimes overthinks or second-guesses decisions</li>
          <li>Prefers structure — less comfortable in chaotic environments</li>
          <li>Might avoid group discussions or debate-style learning</li>
          <li>Can be perfectionistic under pressure</li>
        </ul>
      </div>
    </div>
  </div>
</asp:Content>
