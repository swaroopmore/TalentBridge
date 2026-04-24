<%@ page import="java.util.*, java.sql.*, com.project.model.Internship, com.project.util.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TalentBridge | Internships</title>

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

/* MAIN */
.container {
    width:85%;
    margin:30px auto;
}

h2 {
    margin-bottom:25px;
}

/* GRID */
.grid {
    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(280px, 1fr));
    gap:20px;
}

/* CARD */
.card {
    background:white;
    padding:20px;
    border-radius:12px;
    box-shadow:0 2px 10px rgba(0,0,0,0.08);
    transition:0.2s;
}

.card:hover {
    transform:translateY(-5px);
}

/* TEXT */
.role {
    font-size:18px;
    font-weight:bold;
    color:#222;
}

.company {
    color:#666;
    margin-bottom:10px;
}

/* BADGES */
.badges {
    display:flex;
    gap:10px;
    margin:10px 0;
}

.badge {
    padding:5px 10px;
    border-radius:20px;
    font-size:13px;
}

.money {
    background:#e7f3ff;
    color:#0a66c2;
}

.date {
    background:#fff4e5;
    color:#b26a00;
}

/* BUTTON */
button {
    background:#0a66c2;
    color:white;
    border:none;
    padding:8px 16px;
    border-radius:20px;
    cursor:pointer;
}

button:hover {
    background:#004182;
}

.disabled {
    background:gray;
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

<h2>💼 Available Internships</h2>

<%
String msg = request.getParameter("msg");
if (msg != null) {
    if (msg.equals("applied")) {
%>
        <p style="color:green;">✅ Applied Successfully</p>
<%
    } else if (msg.equals("duplicate")) {
%>
        <p style="color:red;">❌ Already Applied</p>
<%
    } else if (msg.equals("deadline")) {
%>
        <p style="color:red;">⚠ Deadline Passed</p>
<%
    }
}
%>

<div class="grid">

<%
List<Internship> list = (List<Internship>) request.getAttribute("internships");
Integer studentId = (Integer) request.getAttribute("studentId");

if (list != null && studentId != null) {

    Connection con = DBConnection.getConnection();

    for (Internship i : list) {
%>

<div class="card">

    <div class="role"><%= i.getRole() %></div>
    <div class="company"><%= i.getCompanyName() %></div>

    <div class="badges">
        <div class="badge money"> ₹<%= i.getStipend() %></div>
        <div class="badge date">📅 <%= i.getDeadline() %></div>
    </div>

    <%
    String check = "SELECT * FROM applications WHERE student_id=? AND internship_id=?";
    PreparedStatement ps = con.prepareStatement(check);
    ps.setInt(1, studentId);
    ps.setInt(2, i.getInternshipId());

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
    %>
        <button class="disabled" disabled>Applied</button>
    <%
    } else {
    %>
        <form action="applyInternship" method="post">
            <input type="hidden" name="internshipId" value="<%= i.getInternshipId() %>">
            <button type="submit">Apply Now</button>
        </form>
    <%
    }
    %>

</div>

<%
    }
}
%>

</div>

</div>

</body>
</html>