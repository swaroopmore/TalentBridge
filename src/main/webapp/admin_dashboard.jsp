<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String role = (String) session.getAttribute("role");

    if (role == null || !role.equals("ADMIN")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TalentBridge | Admin Dashboard</title>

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

/* LAYOUT */
.main {
    display:flex;
}

/* SIDEBAR */
.sidebar {
    width:220px;
    background:white;
    height:100vh;
    padding-top:20px;
    border-right:1px solid #ddd;
}

.sidebar h3 {
    padding-left:20px;
    color:#0a66c2;
    margin-bottom:10px;
}

.sidebar a {
    display:block;
    padding:12px 20px;
    color:#333;
    text-decoration:none;
    transition:0.2s;
}

.sidebar a:hover {
    background:#f3f2ef;
    color:#0a66c2;
}

/* CONTENT */
.content {
    flex:1;
    padding:30px;
}

/* HEADER */
.header {
    font-size:28px;
    font-weight:bold;
    margin-bottom:20px;
}

/* CARDS */
.cards {
    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(250px, 1fr));
    gap:20px;
}

.card {
    background:white;
    padding:25px;
    border-radius:12px;
    box-shadow:0 2px 10px rgba(0,0,0,0.08);
    cursor:pointer;
    transition:0.25s;
}

.card:hover {
    transform:translateY(-6px);
    box-shadow:0 6px 18px rgba(0,0,0,0.12);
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

<div class="main">

    <!-- SIDEBAR -->
    <div class="sidebar">
        <h3>Admin Panel</h3>

        <!-- ✅ FIXED LINKS -->
        <a href="addCompany.jsp">Add Company</a>
        <a href="addInternship.jsp">Add Internship</a>
        <a href="viewApplications">View Applications</a>
        <a href="reports">Reports</a>
    </div>

    <!-- CONTENT -->
    <div class="content">

        <div class="header">Dashboard</div>

        <div class="cards">

            <!-- CARDS ALSO CLICKABLE -->
            <div class="card" onclick="location.href='addCompany.jsp'">
                <h3>Companies</h3>
                <p>Manage all companies</p>
            </div>

            <div class="card" onclick="location.href='addInternship.jsp'">
                <h3>Internships</h3>
                <p>Create internship opportunities</p>
            </div>

            <div class="card" onclick="location.href='viewApplications'">
                <h3>Applications</h3>
                <p>Review student applications</p>
            </div>

            <div class="card" onclick="location.href='reports'">
                <h3>Reports</h3>
                <p>Analytics and insights</p>
            </div>

        </div>

    </div>

</div>

</body>
</html>