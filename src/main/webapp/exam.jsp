<%@ page import="java.sql.*, com.project.util.DBConnection, com.project.model.User" %>
<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TalentBridge | Online Exam</title>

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

.timer {
    color:#0a66c2;
    font-weight:bold;
}

/* MAIN */
.container {
    display:flex;
    padding:20px;
}

/* LEFT */
.left {
    width:70%;
}

/* CARD */
.card {
    background:white;
    padding:20px;
    border-radius:10px;
    margin-bottom:15px;
    box-shadow:0 2px 8px rgba(0,0,0,0.1);
}

.question {
    font-weight:bold;
    margin-bottom:10px;
}

.option {
    margin:8px 0;
}

/* RIGHT */
.right {
    width:30%;
    padding-left:20px;
}

/* PALETTE */
.palette {
    display:grid;
    grid-template-columns:repeat(5,1fr);
    gap:10px;
}

.box {
    padding:12px;
    text-align:center;
    border-radius:6px;
    background:#ccc;
    cursor:pointer;
    font-weight:bold;
}

.answered {
    background:#0a66c2;
    color:white;
}

/* BUTTON */
.submit-btn {
    margin-top:20px;
    width:100%;
    padding:12px;
    background:#0a66c2;
    color:white;
    border:none;
    border-radius:6px;
    font-weight:bold;
    cursor:pointer;
}

.submit-btn:hover {
    background:#004182;
}
</style>

<script>
let timeLeft = 600; // 10 min

function startTimer() {
    let timer = document.getElementById("timer");

    let interval = setInterval(() => {

        let minutes = Math.floor(timeLeft / 60);
        let seconds = timeLeft % 60;

        timer.innerHTML = minutes + ":" + (seconds < 10 ? "0" : "") + seconds;

        timeLeft--;

        if (timeLeft < 0) {
            clearInterval(interval);
            alert("Time Up! Submitting...");
            setTimeout(() => {
                document.getElementById("examForm").submit();
            }, 100);
        }

    }, 1000);
}

/* TAB SWITCH */
let hiddenCount = 0;
document.addEventListener("visibilitychange", function() {
    if (document.hidden) {
        hiddenCount++;
        if (hiddenCount > 1) {
            fetch("logAction?action=TAB_SWITCH");
            alert("Warning: Tab switching detected!");
        }
    }
});

/* MARK ANSWERED */
function markAnswered(qid) {
    document.getElementById("box"+qid).classList.add("answered");
}

/* CONFIRM SUBMIT */
function confirmSubmit() {
    let checked = document.querySelectorAll('input[type="radio"]:checked');

    if (checked.length === 0) {
        alert("Please answer at least one question!");
        return false;
    }

    return confirm("Are you sure you want to submit the exam?");
}

window.onload = startTimer;
</script>

</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">TalentBridge</div>
    <div class="timer">⏱ Time Left: <span id="timer"></span></div>
</div>

<%
Connection con = DBConnection.getConnection();

User user = (User) session.getAttribute("user");

int userId = user.getUserId();
int examId = 1;

// ATTEMPT
String checkQuery = "SELECT attempt_id FROM exam_attempts WHERE user_id=? AND exam_id=?";
PreparedStatement psCheck = con.prepareStatement(checkQuery);
psCheck.setInt(1, userId);
psCheck.setInt(2, examId);

ResultSet rsCheck = psCheck.executeQuery();

int attemptId = 0;

if (rsCheck.next()) {
    attemptId = rsCheck.getInt("attempt_id");
} else {
    String insert = "INSERT INTO exam_attempts (user_id, exam_id) VALUES (?, ?)";
    PreparedStatement psInsert = con.prepareStatement(insert, Statement.RETURN_GENERATED_KEYS);
    psInsert.setInt(1, userId);
    psInsert.setInt(2, examId);
    psInsert.executeUpdate();

    ResultSet rsGen = psInsert.getGeneratedKeys();
    if (rsGen.next()) {
        attemptId = rsGen.getInt(1);
    }
}
%>

<div class="container">

<!-- LEFT -->
<div class="left">

<form id="examForm" action="submitExam" method="post" onsubmit="return confirmSubmit()">

<input type="hidden" name="attemptId" value="<%= attemptId %>">

<%
String qQuery = "SELECT * FROM questions WHERE exam_id=?";
PreparedStatement ps = con.prepareStatement(qQuery);
ps.setInt(1, examId);

ResultSet rs = ps.executeQuery();

while (rs.next()) {

    int qid = rs.getInt("question_id");
%>

<div class="card" id="q<%=qid%>">

<div class="question">
Q<%= qid %>. <%= rs.getString("question_text") %>
</div>

<%
PreparedStatement ps2 = con.prepareStatement("SELECT * FROM options WHERE question_id=?");
ps2.setInt(1, qid);
ResultSet rs2 = ps2.executeQuery();

while (rs2.next()) {
%>

<div class="option">
<input type="radio" name="q<%=qid%>"
       value="<%= rs2.getInt("option_id") %>"
       onclick="markAnswered(<%=qid%>)">

<%= rs2.getString("option_text") %>
</div>

<%
}
%>

</div>

<%
}
%>

<button type="submit" class="submit-btn">Submit Exam</button>

</form>

</div>

<!-- RIGHT -->
<div class="right">

<h3>Questions</h3>

<div class="palette">

<%
for (int i = 1; i <= 30; i++) {
%>
<div class="box" id="box<%=i%>"
onclick="document.getElementById('q<%=i%>').scrollIntoView();">
<%=i%>
</div>
<% } %>

</div>

</div>

</div>

</body>
</html>