<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="humanities.aspx.cs" Inherits="stream_analysis.user.WebForm22" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


                                  <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">
	    
             <div class="row page-titles mx-0" style="width:96%">
                 <div class="col-sm-6 p-md-0">
                     <div class="welcome-text">
                         <h4>About Courses</h4>
                     </div>
                 </div>
                 <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                     <ol class="breadcrumb">
                         
                         <li class="breadcrumb-item"><a href="javascript:void(0);">Courses</a></li>
                         <li class="breadcrumb-item active"><a href="javascript:void(0);">About Stream</a></li>
                     </ol>
                 </div>
				 </div>

    <section class="py-5 bg-danger text-white text-center">
    <div class="container">
      <h1 class="display-5 fw-bold">🎭 Arts / Humanities Stream</h1>
      <p class="lead">Explore creativity, history, philosophy, literature, and the arts.</p>
    </div>
  </section>

  <!-- Stream Details Section -->
  <section class="py-5">
    <div class="container">

      <!-- Why Arts/Humanities -->
      <div class="mb-5">
        <h3 class="text-danger mb-3">Why Choose Arts/Humanities?</h3>
        <p>Arts/Humanities is the ideal stream for students passionate about human behavior, culture, history, philosophy, and creativity. It fosters critical thinking, communication skills, and a deep understanding of society's development.</p>
      </div>

      <!-- Strengths and Ideal Personality -->
      <div class="row mb-5">
        <!-- Strengths -->
        <div class="col-md-6">
          <div class="card shadow-sm border-start border-success border-4">
            <div class="card-body">
              <h5 class="card-title text-success">✅ Common Strengths</h5>
              <ul class="list-group list-group-flush">
                <li class="list-group-item">Strong verbal and written communication skills</li>
                <li class="list-group-item">Creative and imaginative thinking</li>
                <li class="list-group-item">Analytical skills and ability to critically evaluate ideas</li>
                <li class="list-group-item">Interest in culture, history, and philosophy</li>
              </ul>
            </div>
          </div>
        </div>

        <!-- Ideal Personality -->
        <div class="col-md-6">
          <div class="card shadow-sm border-start border-warning border-4">
            <div class="card-body">
              <h5 class="card-title text-warning">🧠 Ideal Personality Traits</h5>
              <ul class="list-group list-group-flush">
                <li class="list-group-item">Creative and expressive</li>
                <li class="list-group-item">Strong empathy and understanding of people</li>
                <li class="list-group-item">Reflective and introspective</li>
                <li class="list-group-item">Enjoys storytelling, writing, and art</li>
              </ul>
            </div>
          </div>
        </div>
      </div>

      <!-- Career Paths -->
      <div>
        <h4 class="text-danger mb-3">🚀 Top Career Paths in Arts</h4>
        <div class="row g-4">
          <div class="col-md-4">
            <div class="card h-100 border-success">
              <div class="card-body">
                <h5 class="card-title">🎨 Artist / Illustrator</h5>
                <p class="card-text">Express creativity through various media like painting, drawing, sculpture, or digital art.</p>
              </div>
            </div>
          </div>
          <div class="col-md-4">
            <div class="card h-100 border-info">
              <div class="card-body">
                <h5 class="card-title">📚 Writer / Author</h5>
                <p class="card-text">Create stories, poetry, articles, or novels that capture emotions, ideas, and experiences.</p>
              </div>
            </div>
          </div>
          <div class="col-md-4">
            <div class="card h-100 border-warning">
              <div class="card-body">
                <h5 class="card-title">🗣️ Psychologist / Counselor</h5>
                <p class="card-text">Work with individuals to provide therapy and advice, focusing on mental and emotional well-being.</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Retake Quiz Button -->
      <div class="text-center mt-5">
        <a href="interests.html" class="btn btn-outline-danger btn-lg">🔁 Retake Quiz</a>
      </div>

    </div>
  </section>
</asp:Content>
