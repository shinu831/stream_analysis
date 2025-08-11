<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="category_selection.aspx.cs" Inherits="stream_analysis.admin.WebForm42" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    
                  <div class="content-body">
         <!-- row -->
         <div class="container-fluid">

      <title>Select Category</title>
    <!-- Bootstrap CSS CDN -->
<%--    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />--%>
</head>
<body>
    <form>
        <div class="container py-5">
            <h2 class="text-center mb-4">Choose Your Category</h2>
            <div class="row justify-content-center g-4">

                <!-- Science Card -->
                <div class="col-md-4" >
                    <div class="card shadow-sm h-100 text-center border-0">
                        <div class="card-body">
                            <h5 class="card-title">Science</h5>
                            <p class="card-text">Explore the world of physics, chemistry, and biology.</p>
                            <asp:Button ID="btnScience" runat="server" Text="Select Science" CssClass="btn btn-primary" OnClick="btnScience_Click"  />
                        </div>
                    </div>
                </div>

                <!-- Humanities Card -->
                <div class="col-md-4">
                    <div class="card shadow-sm h-100 text-center border-0">
                        <div class="card-body">
                            <h5 class="card-title">Humanities</h5>
                            <p class="card-text">Dive into literature, philosophy, and the arts.</p>
                            <asp:Button ID="btnHumanities" runat="server" Text="Select Humanities" CssClass="btn btn-success" OnClick="btnHumanities_Click"  />
                        </div>
                    </div>
                </div>

                <!-- Commerce Card -->
                <div class="col-md-4">
                    <div class="card shadow-sm h-100 text-center border-0">
                        <div class="card-body">
                            <h5 class="card-title">Commerce</h5>
                            <p class="card-text">Learn about economics, business, and finance.</p>
                            <asp:Button ID="btnCommerce" runat="server" Text="Select Commerce" CssClass="btn btn-warning" OnClick="btnCommerce_Click"  />
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </form>
</body>
             </div>
                      </div>

</asp:Content>
