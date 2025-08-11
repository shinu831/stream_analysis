<%@ Page Title="" Language="C#" MasterPageFile="~/user/Site1.Master" AutoEventWireup="true" CodeBehind="intrested.aspx.cs" Inherits="stream_analysis.user.WebForm14" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

                          <div class="content-body bg-dark-subtle">
         <!-- row -->
         <div class="container-fluid">
	    
             <!DOCTYPE html>
  <title>Career Stream Interest Page</title>
  <style>
    .container {
      max-width: 800px;
      margin: 40px auto;
      background: white;
      padding: 40px;
      border-radius: 10px;
      box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    }

    h1 {
      text-align: center;
      color: #333;
    }

    .intro {
      text-align: center;
      margin-bottom: 30px;
      color: #555;
    }

    .interests-list {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
    }

    .interest-item {
      background: #f0f2f5;
      padding: 15px;
      border-radius: 8px;
      display: flex;
      align-items: center;
    }

    .interest-item input[type="checkbox"] {
      margin-right: 10px;
      transform: scale(1.2);
    }

    .submit-btn {
      margin-top: 30px;
      display: block;
      width: 100%;
      padding: 12px;
      font-size: 16px;
      background-color: #0077ff;
      color: white;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      transition: 0.3s ease;
    }

    .submit-btn:hover {
      background-color: #005fd1;
    }
  </style>

  <div class="container">
    <h1>What Are You Interested In?</h1>
    <p class="intro">Select the areas that excite you the most. This helps us understand your natural preferences and suggest a suitable stream.</p>

    <form action="/submit-interests" method="POST">
      <div class="interests-list">
        <label class="interest-item">
          <input type="checkbox" name="interests" value="Technology" />
          Technology & Computers
        </label>
        <label class="interest-item">
          <input type="checkbox" name="interests" value="Business" />
          Business & Finance
        </label>
        <label class="interest-item">
          <input type="checkbox" name="interests" value="Health" />
          Health & Medicine
        </label>
        <label class="interest-item">
          <input type="checkbox" name="interests" value="Art" />
          Art & Design
        </label>
        <label class="interest-item">
          <input type="checkbox" name="interests" value="Writing" />
          Writing & Languages
        </label>
        <label class="interest-item">
          <input type="checkbox" name="interests" value="Law" />
          Law & Politics
        </label>
        <label class="interest-item">
          <input type="checkbox" name="interests" value="Science" />
          Science & Research
        </label>
        <label class="interest-item">
          <input type="checkbox" name="interests" value="Teaching" />
          Teaching & Helping Others
        </label>
      </div>

      <button type="submit" class="submit-btn">Continue</button>
    </form>
  </div>
    
</div>
                              </div>
    

</asp:Content>
