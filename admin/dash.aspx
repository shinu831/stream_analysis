<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site2.Master" AutoEventWireup="true" CodeBehind="dash.aspx.cs" Inherits="stream_analysis.admin.WebForm39" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<%--             <div class="content-body">
         <div class="container-fluid">--%>
    <style>
 body {
      background-color: #f8f9fa;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .dashboard-header {
      font-weight: 600;
      color: #212529;
    }

    .card {
      border: none;
      border-radius: 0.75rem;
      box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
    }

    .card .card-title {
      font-size: 1.2rem;
      font-weight: 500;
    }

    .card .card-text {
      font-size: 1.8rem;
      font-weight: 600;
    }

    .navbar-brand {
      font-weight: bold;
      color: #0d6efd !important;
    }

    .btn-custom {
      margin-left: 10px;
    }
  </style>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm px-4 mb-4">
    <a class="navbar-brand" href="#">CareerChoice Admin</a>
    <div class="ms-auto">
      <asp:Button ID="Button2" runat="server" Text="🏠 Home" CssClass="btn btn-primary btn-custom" OnClick="Button2_Click" />
      <asp:Button ID="Button1" runat="server" Text="Logout" CssClass="btn btn-dark btn-custom" OnClick="Button1_Click" />
    </div>
  </nav>

  <!-- Dashboard Overview -->
  <div class="container">
    <h2 class="dashboard-header mb-4">Dashboard Overview</h2>
    <div class="row g-4">
      <div class="col-md-6 col-lg-6">
        <div class="card text-white bg-primary">
          <div class="card-body">
            <h5 class="card-title">Total Users</h5>
            <p class="card-text">1,240</p>
          </div>
        </div>
      </div>
      <div class="col-md-6 col-lg-6">
        <div class="card text-white bg-success">
          <div class="card-body">
            <h5 class="card-title">Trending Stream</h5>
            <p class="card-text">Engineering ↑12%</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Stream Analysis Section -->
    <div class="mt-5">
      <h4 class="mb-3">📊 Stream Analysis Graph</h4>
      <div class="p-4 bg-white rounded shadow-sm border">
        <canvas id="streamChart" height="120"></canvas>
      </div>
    </div>
  </div>

  <!-- Chart.js Script -->
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <script>
      const ctx = document.getElementById('streamChart').getContext('2d');
      const streamChart = new Chart(ctx, {
          type: 'line',
          data: {
              labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
              datasets: [
                  {
                      label: 'Science',
                      data: [120, 135, 150, 160, 145, 170],
                      borderColor: '#0d6efd',
                      backgroundColor: 'rgba(13, 110, 253, 0.1)',
                      tension: 0.3,
                      fill: true
                  },
                  {
                      label: 'Humanities',
                      data: [80, 95, 85, 90, 100, 105],
                      borderColor: '#ffc107',
                      backgroundColor: 'rgba(255, 193, 7, 0.1)',
                      tension: 0.3,
                      fill: true
                  },
                  {
                      label: 'Commerce',
                      data: [100, 110, 120, 115, 125, 130],
                      borderColor: '#198754',
                      backgroundColor: 'rgba(25, 135, 84, 0.1)',
                      tension: 0.3,
                      fill: true
                  }
              ]
          },
          options: {
              responsive: true,
              plugins: {
                  legend: {
                      position: 'bottom'
                  },
                  title: {
                      display: true,
                      text: 'Stream Interest Trends (2025)'
                  }
              }
          }
      });
  </script>
</asp:Content>
