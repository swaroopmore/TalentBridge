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
<title>TalentBridge | Add Company</title>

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

/* MAIN CONTAINER */
.container {
    display:flex;
    justify-content:center;
    align-items:center;
    height:90vh;
}

/* FORM CARD */
.form-box {
    width:400px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

/* TITLE */
h2 {
    text-align:center;
    margin-bottom:20px;
    color:#0a66c2;
}

/* LABEL */
label {
    font-size:14px;
    color:#444;
}

/* INPUT */
input {
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:5px;
}

/* BUTTON */
button {
    width:100%;
    padding:10px;
    background:#0a66c2;
    color:white;
    border:none;
    border-radius:20px;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
}

button:hover {
    background:#004182;
}

/* BACK LINK */
.back {
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    color:#0a66c2;
    font-weight:bold;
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

    <div class="form-box">

        <h2>Add Company</h2>

        <form action="addCompany" method="post">

            <label>Company Name</label>
            <input type="text" name="companyName" placeholder="Enter company name" required>

            <label>Location</label>
            <input type="text" name="location" placeholder="Enter location" required>

            <label>Eligibility CGPA</label>
            <input type="number" step="0.1" name="cgpa" placeholder="Enter CGPA (0-10)" required>

            <button type="submit">Add Company</button>

        </form>

        <a href="admin_dashboard.jsp" class="back">← Back to Dashboard</a>

    </div>

</div>

</body>
</html>