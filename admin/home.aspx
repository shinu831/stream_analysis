<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1.Master" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="stream_analysis.admin.WebForm37" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                <div class="content-body bg-white" >
     <!-- row -->
     <div class="container-fluid ">

        <!-- Main Content -->
   <center> 
      <h2 id="home">Welcome, Admin 👋</h2>
      <p>This is your stream analysis dashboard for helping students choose the right career path.</p></center>



<style>
        .welcome-banner {
            background-color: #f8f9fa;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
        }

        .quick-links a {
            min-width: 180px;
        }

        body {
    background-color: white;
}

.heading{
    font-size:20px;
    font-weight:600;
    color:#3D5AFE;

}

  .line1{
    color:darkblue;
    font-size:12px;

  }
   .line2{
    color:darkblue;
    font-size:12px;
    
  }
   .line3{
    color:darkblue;
    font-size:12px;
    
  }

  .cards{

    transition: all 0.2s ease;
    cursor: pointer;
    

  }
    


.cards:hover{

    box-shadow: 5px 6px 6px 2px #e9ecef;
    transform: scale(1.1);
   
}
    </style>
        <div class="main text-center mt-5">
        </div>
                           
        <div class="container  justify-content-center">
           
         <div class="row g-0">

           <div class="col-md-3 border-right">
                <div class="cards">
                    
               
                <div class="first bg-white p-4 text-center">
                    <img src="https://img.icons8.com/clouds/100/000000/box.png" />

                    <h5>Stream Explorer</h5>
                <p class="line1">Explore different career paths and their potential for student growth.</p>
                    
                </div>

                 </div>
                  
           </div>

        <div class="col-md-4 border-right">
            <div class="cards">
           <div class=" second bg-white p-4 text-center">
                    <img src="https://img.icons8.com/clouds/100/000000/groups.png"/>

                    <h5>Student Insights</h5>
                    <p class="line2">Analyze student performance to guide them towards the right stream.</p>
                    
                </div>
            </div>

        </div>

        <div class="col-md-4">

            <div class="cards">
            <div class=" third bg-white p-4 text-center">
                     <img src="https://img.icons8.com/fluent/100/000000/trophy.png"/>
                    <h5>Career Success</h5>
                    <p class="line3">Support students in choosing streams that align with their career goals.</p>
                </div>
                </div>
        </div>
     </div>
    </div>
        </div>   
    </div></asp:Content>
