<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site2.Master" AutoEventWireup="true" CodeBehind="dashbord.aspx.cs" Inherits="stream_analysis.user.WebForm26" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%--                                          <div class="content-body bg-white">
         <!-- row -->
         <div class="container-fluid">--%>

             <style>
    .card:hover {
      transform: scale(1.02);
      transition: 0.5s ease;
    }
    .dashboard-header {
/*      background: linear-gradient(135deg, #0d6efd, #6610f2);
*/      color: white;
      padding: 40px 20px;
      border-radius: 0 0 20px 20px;
      margin-bottom: 30px;
    }
  </style>
</head>
<body>


          <nav class="navbar navbar-expand-lg navbar-light bg-light px-4">
        <a class="navbar-brand" >CareerChoice</a>
        <div class="ms-auto">
<%--            <asp:Button ID="Button2" runat="server" Text="🏠 Home" class="btn btn-warning" OnClick="Button2_Click"  />--%>
              <asp:Button ID="Button1" runat="server" Text="Logout" class="btn btn-dark" OnClick="Button1_Click"/>
            <asp:Button ID="Button2" runat="server" Text="🏠 Home" class="btn btn-secondary" OnClick="Button2_Click" />
        </div>
      </nav>

<!-- Header -->
<div class="dashboard-header text-center bg-primary">
  <h1 class="fw-bold text-white" >Welcome to Your Career Dashboard</h1>
  <p class="lead">Analyze your interests and find the right stream for you</p>
</div>

<!-- Main Content -->
<div class="container">
  <div class="row g-4">

    <!-- Take Quiz -->
    <div class="col-md-4">
      <div class="card text-center shadow-sm">
        <div class="card-body">
          <h4 class="card-title">📝 Take Stream Quiz</h4>
          <p class="card-text">Answer a few questions to discover your ideal stream.</p>
          <a href="view_main_stream.aspx" class="btn btn-info">Start Quiz</a>
        </div>
      </div>
    </div>

    <!-- View Recommendation -->
    <div class="col-md-4">
      <div class="card text-center shadow-sm">
        <div class="card-body">
          <h4 class="card-title">📊 View Stream Result</h4>
          <p class="card-text">See your recommended stream based on your answers.</p>
          <a href="view_result.aspx" class="btn btn-success">View Result</a>
        </div>
      </div>
    </div>

    <!-- Explore Careers -->
    <div class="col-md-4">
      <div class="card text-center shadow-sm">
        <div class="card-body">
          <h4 class="card-title">🎓 Career Paths</h4>
          <p class="card-text">Explore careers in Science, Commerce, and Humanities.</p>
          <a href="category.aspx" class="btn btn-warning">Explore</a>
        </div>
      </div>
    </div>

    <!-- Resources -->
    <div class="col-md-6">
      <div class="card text-center shadow-sm">
        <div class="card-body">
          <h4 class="card-title">📚 Learning Resources</h4>
          <p class="card-text">Access free courses and guides for every stream.</p>
          <a href="https://www.mindler.com/blog/stream-selection/#:~:text=Mindler%20Programs%20for%20Stream%20Selection&text=Learn%20Program:%20This%20program%20gives,%2Dto%2Ddate%20career%20content." class="btn btn-dark">Browse Resources</a>
        </div>
      </div>
    </div>

    <!-- Profile & Settings -->
    <div class="col-md-6">
      <div class="card text-center shadow-sm">
        <div class="card-body">
          <h4 class="card-title">👤 Profile </h4>
          <p class="card-text">Update your info and customize preferences.</p>
          <a href="profl.aspx" class="btn btn-secondary">Manage</a>
        </div>
      </div>
    </div>
      </div>
    </div>
    
  </div>
</div>

</asp:Content>
