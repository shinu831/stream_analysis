<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="quiz2.aspx.cs" Inherits="stream_analysis.user.WebForm25" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


                                      <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">

    <head>
  <meta charset="UTF-8">
  <title>Career Stream Analyzer</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .hero {
      background: linear-gradient(135deg, #4a00e0, #8e2de2);
      color: white;
      padding: 100px 20px;
      text-align: center;
    }
    .card:hover {
      box-shadow: 0 0 20px rgba(0,0,0,0.2);
      transition: 0.3s ease;
    }
  </style>
</head>
<body>

  <!-- Hero Section -->
  <section class="hero">
    <h1 class="display-4 fw-bold">Career Stream Analyzer</h1>
    <p class="lead mt-3">Discover your ideal stream: Science, Commerce, or Humanities.</p>
    <a href="#quiz" class="btn btn-light btn-lg mt-4">Take the Quiz</a>
  </section>

  <!-- Stream Cards Section -->
  <section class="container py-5" id="quiz">
    <div class="text-center mb-5">
      <h2>Explore the Streams</h2>
      <p class="text-muted">Get to know the paths before you decide.</p>
    </div>
    <div class="row g-4">
      <div class="col-md-4">
        <div class="card h-100 text-center p-3">
          <h3>🔬 Science</h3>
          <p>For future doctors, engineers, IT experts, and researchers.</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card h-100 text-center p-3">
          <h3>📊 Commerce</h3>
          <p>Great for those interested in business, economics, or entrepreneurship.</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card h-100 text-center p-3">
          <h3>📚 Humanities</h3>
          <p>Perfect for creative thinkers, teachers, writers, and social workers.</p>
        </div>
      </div>
    </div>
    <div class="text-center mt-5">
      <a href="quiz.aspx" class="btn btn-primary btn-lg">Start Quiz</a>
    </div>
      </div>
                                          </div>
  </section>
</asp:Content>
