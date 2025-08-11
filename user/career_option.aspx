<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="career_option.aspx.cs" Inherits="stream_analysis.user.WebForm16" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                                  <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">
	    

    <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Top Career Options</title>
  <style>
    .container {
      max-width: 1100px;
      margin: 0 auto;
    }

    h1 {
      text-align: center;
      margin-bottom: 40px;
      color: #333;
    }

    .stream-section {
      margin-bottom: 50px;
    }

    .stream-title {
      font-size: 24px;
      color: #007bff;
      margin-bottom: 20px;
      border-bottom: 2px solid #e0e0e0;
      padding-bottom: 5px;
    }

    .career-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
      gap: 20px;
    }

    .career-card {
      background-color: white;
      border-radius: 10px;
      padding: 20px;
      box-shadow: 0 6px 12px rgba(0,0,0,0.08);
      transition: 0.3s;
    }

    .career-card:hover {
      transform: translateY(-5px);
    }

    .career-title {
      font-size: 18px;
      font-weight: bold;
      color: #222;
      margin-bottom: 10px;
    }

    .career-desc {
      font-size: 14px;
      color: #666;
    }
  </style>
</head>
<body>

  <div class="container">
    <h1>🌟 Top Career Options</h1>

    <!-- Science -->
    <div class="stream-section">
      <div class="stream-title">🔬 Science Stream</div>
      <div class="career-grid">
        <div class="career-card">
          <div class="career-title">Doctor</div>
          <div class="career-desc">Diagnose and treat patients, specialize in various fields like surgery, pediatrics, or cardiology.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Engineer</div>
          <div class="career-desc">Solve real-world problems using science and math. Fields include software, civil, mechanical, etc.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Scientist</div>
          <div class="career-desc">Conduct research in physics, biology, chemistry, or space to discover new knowledge and innovations.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Pharmacist</div>
          <div class="career-desc">Prepare and dispense medications, counsel patients on drug usage, and manage prescriptions.</div>
        </div>
      </div>
    </div>

    <!-- Commerce -->
    <div class="stream-section">
      <div class="stream-title">💼 Commerce Stream</div>
      <div class="career-grid">
        <div class="career-card">
          <div class="career-title">Chartered Accountant</div>
          <div class="career-desc">Handle accounting, audits, taxes, and finances for businesses and individuals.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Business Analyst</div>
          <div class="career-desc">Analyze data and trends to improve business strategies and decision-making.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Entrepreneur</div>
          <div class="career-desc">Start and manage your own business, bringing innovative products or services to market.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Investment Banker</div>
          <div class="career-desc">Help clients raise capital, manage assets, and advise on financial matters.</div>
        </div>
      </div>
    </div>

    <!-- Arts -->
    <div class="stream-section">
      <div class="stream-title">🎨 Arts & Humanities</div>
      <div class="career-grid">
        <div class="career-card">
          <div class="career-title">Psychologist</div>
          <div class="career-desc">Study human behavior, provide counseling, and support mental health therapy.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Journalist</div>
          <div class="career-desc">Research, write, and report news stories for TV, newspapers, and digital platforms.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Lawyer</div>
          <div class="career-desc">Advocate for clients, interpret laws, and represent cases in court.</div>
        </div>
        <div class="career-card">
          <div class="career-title">Graphic Designer</div>
          <div class="career-desc">Create visual content for print, web, and branding using tools like Photoshop and Illustrator.</div>
        </div>
      </div>
    </div>

  </div>
</asp:Content>
