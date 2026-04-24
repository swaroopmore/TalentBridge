<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>

<%
    String role = (String) session.getAttribute("role");

    if (role == null || !role.equals("STUDENT")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>TalentBridge | Student Dashboard</title>

<style>
body {
    margin:0;
    font-family: 'Segoe UI', Arial;
    background:#f3f2ef;
}

/* NAVBAR */
.navbar {
    background:white;
    padding:12px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    border-bottom:1px solid #ddd;
}

.logo {
    font-size:22px;
    font-weight:bold;
    color:#0a66c2;
}

.logout {
    text-decoration:none;
    color:#666;
    font-weight:bold;
}

.logout:hover {
    color:#0a66c2;
}

/* MAIN LAYOUT */
.container {
    width:85%;
    margin:30px auto;
}

/* HEADER */
.header {
    font-size:28px;
    font-weight:bold;
    margin-bottom:20px;
}

/* CARDS */
.cards {
    display:flex;
    gap:20px;
}

.card {
    flex:1;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 2px 8px rgba(0,0,0,0.1);
    cursor:pointer;
    transition:0.2s;
}

.card:hover {
    transform:translateY(-5px);
}

.card h3 {
    margin:0;
    color:#0a66c2;
}

.card p {
    color:#555;
    margin-top:10px;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">TalentBridge</div>
    <a href="logout" class="logout">Logout</a>
</div>

<div class="container">

    <!-- HEADER -->
    <div class="header">
        Welcome, Student 👨‍🎓
    </div>

    <!-- CARDS -->
    <div class="cards">

        <!-- INTERNSHIPS -->
        <div class="card" onclick="location.href='viewInternships'">
            <h3>Internships</h3>
            <p>Browse and apply for internship opportunities</p>
        </div>

        <!-- EXAM -->
        <div class="card" onclick="location.href='checkEligibility'">
            <h3>Take Exam</h3>
            <p>Attempt eligibility test and get shortlisted</p>
        </div>

    </div>

</div>

</body>
</html>