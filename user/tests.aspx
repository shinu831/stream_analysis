<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="tests.aspx.cs" Inherits="stream_analysis.user.WebForm27" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

        <style>
div#test{ border:#000 1px solid; padding:10px 40px 40px 40px; }
</style>

	<script>
        var pos = 0, test, test_status, question, choice, choices, chA, chB, chC, correct = 0;
        var questions = [


            ["You can overtake a vehicle that is in the front", "Through the left side of the vehicle ahead", "Through the right side of the vehicle ahead", "If the road is wide enough", "B"],
            //["science", "1", "Mathematics", "Science (Physics, Chemistry, Biology)", "Social Studies (History, Civics, Geography)", "Business Studies or Economics", "Science(Physics, Chemistry, Biology)","Which subjects do you enjoy the most?"]

        ];
        function _(x) {
            return document.getElementById(x);
        }
        function renderQuestion() {
            test = _("test");
            if (pos >= questions.length) {
                test.innerHTML = "<h2>You got " + correct + " of " + questions.length + " questions correct</h2>";
                _("test_status").innerHTML = "Test Completed";
                pos = 0;
                correct = 0;
                return false;
            }
            _("test_status").innerHTML = "Question " + (pos + 1) + " of " + questions.length;
            question = questions[pos][0];
            chA = questions[pos][1];
            chB = questions[pos][2];
            chC = questions[pos][3];
            test.innerHTML = "<h3>" + question + "</h3>";
            test.innerHTML += "<input type='radio' name='choices' value='A'> " + chA + "<br>";
            test.innerHTML += "<input type='radio' name='choices' value='B'> " + chB + "<br>";
            test.innerHTML += "<input type='radio' name='choices' value='C'> " + chC + "<br><br>";
            test.innerHTML += "<button onclick='checkAnswer()'>Submit Answer</button>";
        }
        function checkAnswer() {
            choices = document.getElementsByName("choices");
            for (var i = 0; i < choices.length; i++) {
                if (choices[i].checked) {
                    choice = choices[i].value;
                }
            }
            if (choice == questions[pos][4]) {
                correct++;
            }
            pos++;
            renderQuestion();
        }
        window.addEventListener("load", renderQuestion, false);
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    	                                  <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">

<h2 id="test_status"></h2>
<div id="test"></div>

             <asp:GridView ID="GridView1" runat="server" class="table table-hover my-0"></asp:GridView>
			 </div>
				 </div>
	

</asp:Content>
