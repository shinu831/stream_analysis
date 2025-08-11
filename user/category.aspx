<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="category.aspx.cs" Inherits="stream_analysis.user.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                <div class="content-body bg-white" >
            <!-- row -->
            <div class="container-fluid ">
				    
               
                 <div class="col-xl-12">
                        <div class="card bg-white">
                            <div class="card-header">
                                <h5 class="card-title">How to Choose the Right Stream after 10th</h5>
                            </div>
                            
                            <div class="card-body mb-0">
                                <p class="card-text">After your 10th Board Exams, choosing the appropriate stream has a significant impact on your future and professional path.
                                    It’s that phase in your career where parents and pupils are equally anxious and full of joy. The student’s chosen stream significantly influences the student’s further studies and career opportunities. Here’s the guide that can help you make an informed decision.</p>
                                                <div class="col-xl-12">
                        <div class="card">
                            <img class="card-img-top img-fluid" src="./images/card/1.png" alt="Card image cap">
                            <div class="card-body">
                                <p class="card-text">Deciding your future path after grade 10th can feel a bit confusing. To get stuck on between science, commerce, math, humanities, or the arts—pondering on which is the best fit for you? No worries, which stream should I choose after 10th? Quiz is just made for students like you.

So, if you’re in 10th grade or planning ahead, this quick and insightful quiz will clear up your confusion and help you make an informed choice. Your journey to the right career begins here—take which stream to choose after 10th? Quiz and know which is the right one for you!
                                    </p>
                            </div>
                        </div>
                    </div> 
<%--                                <a href="view_question.aspx" class="btn btn-dark btn-card" data-bs-toggle="button" style="margin-left:45%; height: 19px;">Go</a>--%>
                                <asp:Button ID="btn_go" runat="server" Text="Go" OnClick="btn_go_Click" Style="margin-left:50%" class="btn btn-primary" />
                            </div>
                            </div>
                        </div>
                    
                 <div class="col-xl-12">
        <div class="card bg-white">
            <div class="card-header">
                <h5 class="card-title">How to Choose the Right Stream after 12th</h5>
            </div>
            <div class="card-body mb-0">
                <p class="card-text">Every year 5 out of 10 students switche their career choice after 12.One of the major reasons for this is the wrong selection after class 10th.Students end up picking a course of their parent's choice get influenced by their friend's decision.This happends because students are are not aware about  making the right choice and this makes them regret their decision later on.Choosing a stream that matches your field of interest,personality  and inclination is important your career depends on it.Three most of the popular streams are :Science,Commerce and Humanities/Arts.
                        <div class="card">
                            <img class="card-img-top img-fluid" src="./images/card/2.png" alt="Card image cap">
                            <div class="card-body">
                                <p class="card-text">Have you ever tried asking a student studying in 12th grade what he or she wants to do? You are most likely going to get some of the most confusing answers ever. It is mostly not because they do not have an ambition or an aim, it is mostly due to them not knowing which path they need to take after they are done with their 12th grade courses. Most students also believe that once they are done with the 12th grade they can go for whatever they want which is true however knowing what courses after 12th you need to take and how to follow them is also important.Especially since now, there are multiple options that your normal conventional undergraduate streams such as BA, BSc, and BCom it has become hard to choose one field based on your interests. Not to mention how globalization has also played a major role in opening up multiple career options. If you are also among those who want to check what courses after 12th are the best then here’s a guide for you where you will get in detail about all the courses you can pursue along with how to achieve them. </p>
                            </div>
                        </div>
                    </div>
                   <center>  <asp:Button ID="btn1_go" runat="server" Text="Go" OnClick="btn1_go_Click" class="btn btn-primary"/></center> 

            </div>
            </div>
        </div>
    </div>

</asp:Content>
