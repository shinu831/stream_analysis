<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="stream_analysis.user.WebForm29" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

       <div class="content-body" >
     <div class="container-fluid">

         
<style>
    .welcome-box {
/*        background: linear-gradient(90deg, #0d6efd 0%, #6610f2 100%);
*/        color: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }
    .quick-links a {
        min-width: 180px;
    }

</style>

<div class="container mt-4">

    <!-- Welcome Section -->
    <div class="welcome-box text-center mb-4 bg-primary">
        <h2>Welcome, <asp:Label ID="lblStudentName" runat="server" Text="Student"></asp:Label> 👋</h2>
        <p class="mb-0">Explore your stream options, take AptitudeTest, and discover your career path.</p>
    </div>


<%--    <!-- Recommended Stream Based on Assessment -->
    <div class="card shadow-sm border-primary mb-5">
        <div class="card-header bg-primary text-white">
            🎯 Your Recommended Stream
        </div>
        <div class="card-body">
            <h5 class="card-title">Science Stream</h5>
            <p class="card-text">Based on your assessment, the Science stream aligns best with your skills and interests. Explore careers in engineering, medicine, data science, and more!</p>
            <a href="science_details.aspx" class="btn btn-primary">Explore Science Stream</a>
        </div>
    </div>--%>

    <!-- Stream Options Preview -->
    <div class="mb-4">
        <h4>Available Streams</h4>
        <div class="row g-4 mt-2">
            <div class="col-md-4">
                <div class="card border-success shadow-sm">
                    <div class="card-body">
                        <h5 class="text-success">Commerce</h5>
                        <p>Finance, accounting, marketing, and business management careers.</p>
<%--                        <a href="commerce_details.aspx" class="btn btn-outline-success btn-sm">Learn More</a>--%>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card border-warning shadow-sm">
                    <div class="card-body">
                        <h5 class="text-warning">Humanities</h5>
                        <p>Psychology, law, arts, journalism, and social work opportunities.</p>
<%--                        <a href="humanities_details.aspx" class="btn btn-outline-warning btn-sm">Learn More</a>--%>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card border-primary shadow-sm">
                    <div class="card-body">
                        <h5 class="text-primary">Science</h5>
                        <p>Engineering, medicine, AI, and research-based careers.</p>
<%--                        <a href="science_details.aspx" class="btn btn-outline-primary btn-sm">Learn More</a>--%>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>
         </div>
           </div>
</asp:Content>
