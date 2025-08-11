<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site2.Master" AutoEventWireup="true" CodeBehind="exam.aspx.cs" Inherits="stream_analysis.user.WebForm36" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Quiz</title>

  <!-- fonts -->
  <link rel="stylesheet" href="assets/fonts/font.css">

  <!-- fontawesome 5 -->
  <link rel="stylesheet" href="../../../ajax/libs/font-awesome/6.2.1/css/all.min.css">

  <!-- bootstrap 5 -->
  <link rel="stylesheet" href="assets/css/Bootstrap/bootstrap.min.css">

  <!-- Custom Css Files -->
  <link rel="stylesheet" href="assets/css/style.css">
  <link rel="stylesheet" href="assets/css/responsive.css">
  <link rel="stylesheet" href="assets/css/animation.css">

  <!-- thankyou css -->
  <link rel="stylesheet" href="assets/css/thankyou.css">


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



    <main class="overflow-hidden">
        <header>
            <div class="container no-div">
                <div class="step-count">
                    <div class="step-count-bar active">
                        <div class="step-number">
                            <div class="number-inner">1</div>
                        </div>
                    </div>
                    <div class="step-count-bar">
                        <div class="step-number">
                            <div class="number-inner">2</div>
                        </div>
                    </div>
                    <div class="step-count-bar">
                        <div class="step-number">
                            <div class="number-inner">3</div>
                        </div>
                    </div>
                    <div class="step-count-bar">
                        <div class="step-number">
                            <div class="number-inner">4</div>
                        </div>
                    </div>
                    <div class="step-count-bar no-line">
                        <div class="step-number">
                            <div class="number-inner">5</div>
                        </div>
                    </div>


                </div>
            </div>
            <div class="timer">
                <div class="timer-inner">
                    <div class="timer-count">
                        <span id="countdown-timer">60</span>
                        sec
                    </div>
                </div>
            </div>
        </header>
         
        <div class="quiz-main">
            <div class="container show-section">
  <asp:Repeater ID="Repeater1" runat="server">
 <ItemTemplate>

    

                    <!-- step 1 -->
                    <section class="steps">

                        <!-- question -->
                        <h2 class="quiz-question">
                            <%# Eval("Question") %>
                        </h2>

                        <!-- form -->
                        <fieldset id="step<%# Eval("#") %>">
                            <div class="row">
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left">
                                        <input class="op1" type="radio" name="op1" value="Andaman islands">
                                        <label><%# Eval("Option 1") %></label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-100">
                                        <input class="op2" type="radio" name="op1" value=">Nicobar islands">
                                        <label><%# Eval("Option 2")  %></label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-200">
                                        <input class="op3" type="radio" name="op1" value="both (a) and (b)">
                                        <label><%# Eval("Option 3") %>)</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-300">
                                        <input class="op4" type="radio" name="op1" value="None of the above">
                                        <label><%# Eval("Option 4") %></label>
                                    </div>
                                </div>
                            </div>
                        </fieldset>


                        <!-- next previous button -->
                        <div class="next-prev">
                            <!-- <button type="button" class="prev"><i class="fa-solid fa-arrow-left"></i>last question</button> -->
                            <button type="button" id="step<%# Eval("#") %>btn" class="next">next question<i class="fa-solid fa-arrow-right"></i></button>
                        </div>
                    </section>


                   <%-- <!-- step 2 -->
                    <section class="steps">

                        <!-- question -->
                        <h2 class="quiz-question">
                            How long is the border between the United States and Canada?;
                        </h2>

                        <!-- form -->
                        <fieldset id="step2">
                            <div class="row">
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left">
                                        <input class="op1" type="radio" name="op2" value="3,525 miles">
                                        <label>3,525 miles</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-100">
                                        <input class="op2" type="radio" name="op2" value="5,525 miles">
                                        <label>5,525 miles</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-200">
                                        <input class="op3" type="radio" name="op2" value="4,525 miles">
                                        <label>4,525 miles</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-300">
                                        <input class="op4" type="radio" name="op2" value="6,525 miles">
                                        <label>6,525 miles</label>
                                    </div>
                                </div>
                            </div>
                        </fieldset>

                        <!-- next previous button -->
                        <div class="next-prev">
                            <button type="button" class="prev"><i class="fa-solid fa-arrow-left"></i>last question</button>
                            <button type="button" id="step2btn" class="next">next question<i class="fa-solid fa-arrow-right"></i></button>
                        </div>
                    </section>

                    <!-- step 3 -->
                    <section class="steps">

                        <!-- question -->
                        <h2 class="quiz-question">
                            In which US state did the Scopes Monkey Trial happen?
                        </h2>

                        <!-- form -->
                        <fieldset id="step3">
                            <div class="row">
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left">
                                        <input class="op1" type="radio" name="op3" value="Maryland">
                                        <label>Maryland</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-100">
                                        <input class="op2" type="radio" name="op3" value="South Dakota">
                                        <label>South Dakota</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-200">
                                        <input class="op3" type="radio" name="op3" value="Indiana">
                                        <label>Indiana</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-300">
                                        <input class="op4" type="radio" name="op3" value="Tennessee">
                                        <label>Tennessee</label>
                                    </div>
                                </div>
                            </div>
                        </fieldset>

                        <!-- next previous button -->
                        <div class="next-prev">
                            <button type="button" class="prev"><i class="fa-solid fa-arrow-left"></i>last question</button>
                            <button type="button" id="step3btn" class="next">next question<i class="fa-solid fa-arrow-right"></i></button>
                        </div>
                    </section>

                    <!-- step 4 -->
                    <section class="steps">

                        <!-- question -->
                        <h2 class="quiz-question">
                            In which museum can you find Leonardo Da Vinci's Mona Lisa?
                        </h2>

                        <!-- form -->
                        <fieldset id="step4">
                            <div class="row">
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left">
                                        <input class="op1" type="radio" name="op4" value="Le Louvre">
                                        <label>Le Louvre</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-100">
                                        <input class="op2" type="radio" name="op4" value="Uffizi Museum">
                                        <label>Uffizi Museum</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-200">
                                        <input class="op3" type="radio" name="op4" value="British Museum">
                                        <label>British Museum</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-300">
                                        <input class="op4" type="radio" name="op4" value="Metropolitan Museum of Art">
                                        <label>Metropolitan Museum of Art</label>
                                    </div>
                                </div>
                            </div>
                        </fieldset>

                        <!-- next previous button -->
                        <div class="next-prev">
                            <button type="button" class="prev"><i class="fa-solid fa-arrow-left"></i>last question</button>
                            <button type="button" id="step4btn" class="next">next question<i class="fa-solid fa-arrow-right"></i></button>
                        </div>
                    </section>

                    <!-- step 5 -->
                    <section class="steps">

                        <!-- question -->
                        <h2 class="quiz-question">
                            In which city can you find the Prado Museum?
                        </h2>

                        <!-- form -->
                        <fieldset id="step5">
                            <div class="row">
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left">
                                        <input class="op1" type="radio" name="op5" value="Buenos Aires">
                                        <label>Buenos Aires</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-100">
                                        <input class="op2" type="radio" name="op5" value="Barcelona">
                                        <label>Barcelona</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-200">
                                        <input class="op3" type="radio" name="op5" value="Santiago">
                                        <label>Santiago</label>
                                    </div>
                                </div>
                                <div class="col-md-3 tab-50 mob-100">
                                    <div class="radio-btn bounce-left delay-300">
                                        <input class="op4" type="radio" name="op5" value="Madrid">
                                        <label>Madrid</label>
                                    </div>
                                </div>
                            </div>
                        </fieldset>

                        <!-- next previous button -->
                        <div class="next-prev">
                            <button type="button" class="prev"><i class="fa-solid fa-arrow-left"></i>last question</button>
                            <button type="button" id="sub" class="next">Submit<i class="fa-solid fa-arrow-right"></i></button>
                        </div>
                    </section>--%>

                
        </ItemTemplate>
 </asp:Repeater>
        </div>

    </div>

        <img class="question" src="assets/images/question.jpg" alt="">

        
        <!-- result -->
        <div class="loadingresult">
            <img src="assets/images/loading.gif" alt="loading">
        </div>


        <!-- result -->
        <div class="loadingresult">
            <img src="assets/images/loading.gif" alt="loading">
        </div>

        <div class="thankyou-page">
            <header class="thankyouheader">
                <h2>
                    Quiz has been taken
                </h2>
            </header>
            <main class="thankyou-page-inner">
                <img src="assets/images/thankyou-check.png" alt="">
                <span>Your answer has been submitted</span>
                <h1>Thankyou for taking Quiz</h1>
                <div class="subscribe">
                    <input type="text" placeholder="Your Email">
                    <button type="button">subscribe now</button>
                </div>
            </main>
        </div>
    </main>

    <div id="error"></div>

    <!-- bootstrap 5 -->
    <script src="assets/js/Bootstrap/bootstrap.min.js"></script>

    <!-- jQuery -->
    <script src="assets/js/jQuery/jquery-3.6.3.min.js"></script>

    <!-- Thankyou JS -->
    <script src="assets/js/thankyou.js"></script>

    <!-- Custom js -->
    <script src="assets/js/custom.js"></script>
    
</asp:Content>
