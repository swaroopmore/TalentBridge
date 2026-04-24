<%@ page import="java.sql.*, com.project.util.DBConnection" %>
<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String roleSession = (String) session.getAttribute("role");

    if (roleSession == null || !roleSession.equals("ADMIN")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TalentBridge | Add Internship</title>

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

/* CONTAINER */
.container {
    display:flex;
    justify-content:center;
    align-items:center;
    height:110vh;
}

/* FORM BOX */
.form-box {
    width:420px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 4px 15px rgba(0,0,0,0.1);
}

/* TITLE */
h2 {
    text-align:center;
    margin-bottom:30px;
    color:#0a66c2;
}

/* LABEL */
label {
    font-size:14px;
    color:#444;
}

/* INPUT + SELECT */
input, select {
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

<h2>Add Internship</h2>

<form action="addInternship" method="post">

    <label>Select Company</label>
    <select name="companyId" required>
        <%
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM companies");

            while (rs.next()) {
        %>
            <option value="<%= rs.getInt("company_id") %>">
                <%= rs.getString("company_name") %>
            </option>
        <%
            }
        %>
    </select>

    <label>Role</label>
    <input type="text" name="role" placeholder="Enter role (e.g. Java Developer)" required>

    <label>Stipend</label>
    <input type="number" step="0.01" name="stipend" placeholder="Enter stipend amount">

    <label>Deadline</label>
    <input type="date" name="deadline" required>

    <button type="submit">Add Internship</button>

</form>

<a href="admin_dashboard.jsp" class="back">← Back to Dashboard</a>
<a href="addCompany.jsp" class="back">Add More Companies</a>

</div>

</div>

</body>
</html>