<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
    Integer scoreObj = (Integer) request.getAttribute("score");
    int score = (scoreObj != null) ? scoreObj : 0;

    int total = 30;
    boolean pass = score >= 15;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TalentBridge | Result</title>

<style>
body {
    margin:0;
    font-family:'Segoe UI', Arial;
    background:#f3f2ef;
}

/* NAVBAR */
.navbar {
    background:white;
    padding:12px 40px;
    display:flex;
    justify-content:space-between;
    border-bottom:1px solid #ddd;
}

.logo {
    font-size:22px;
    font-weight:bold;
    color:#0a66c2;
}

/* MAIN */
.container {
    display:flex;
    justify-content:center;
    align-items:center;
    height:90vh;
}

/* CARD */
.card {
    background:white;
    padding:40px;
    width:400px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

/* TITLE */
.title {
    font-size:20px;
    color:#666;
    margin-bottom:10px;
}

/* SCORE */
.score {
    font-size:42px;
    font-weight:bold;
    margin:20px 0;
    color:#333;
}

/* STATUS */
.status {
    font-size:18px;
    font-weight:bold;
    margin-bottom:20px;
}

.pass {
    color:#057642; /* LinkedIn green */
}

.fail {
    color:#cc1016; /* LinkedIn red */
}

/* PROGRESS BAR */
.progress-bar {
    width:100%;
    height:10px;
    background:#ddd;
    border-radius:5px;
    overflow:hidden;
    margin-bottom:20px;
}

.progress {
    height:100%;
    background:#0a66c2;
}

/* BUTTON */
.btn {
    display:inline-block;
    padding:10px 20px;
    background:#0a66c2;
    color:white;
    text-decoration:none;
    border-radius:6px;
    font-weight:bold;
}

.btn:hover {
    background:#004182;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">TalentBridge</div>
    <div>Exam Result</div>
</div>

<div class="container">

<div class="card">

<div class="title">Your Score</div>

<div class="score">
    <%= score %> / <%= total %>
</div>

<div class="progress-bar">
    <div class="progress" style="width:<%= (score * 100 / total) %>%"></div>
</div>

<div class="status <%= pass ? "pass" : "fail" %>">
    <%= pass ? "PASSED 🎉" : "FAILED ❌" %>
</div>

<a href="student_dashboard.jsp" class="btn">
    Back to Dashboard
</a>

</div>

</div>

</body>
</html>