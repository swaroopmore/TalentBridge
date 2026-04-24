<%@ page import="java.util.*" %>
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
<title>TalentBridge | Applications</title>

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
    width:90%;
    margin:30px auto;
}

/* TITLE */
h2 {
    margin-bottom:20px;
}

/* TABLE */
table {
    width:100%;
    border-collapse:collapse;
    background:white;
    border-radius:10px;
    overflow:hidden;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

th {
    background:#f3f2ef;
    text-align:left;
    padding:15px;
    color:#333;
}

td {
    padding:15px;
    border-top:1px solid #eee;
}

/* ROW HOVER */
tr:hover {
    background:#fafafa;
}

/* STATUS */
.status {
    font-weight:bold;
}

.selected {
    color:green;
}

.applied {
    color:#0a66c2;
}

.rejected {
    color:red;
}

/* BUTTONS */
button {
    padding:6px 12px;
    border:none;
    border-radius:15px;
    cursor:pointer;
    font-size:13px;
    margin-right:5px;
}

.shortlist {
    background:#e7f3ff;
    color:#0a66c2;
}

.reject {
    background:#ffe7e7;
    color:red;
}

.select {
    background:#e6fff2;
    color:green;
}

button:hover {
    opacity:0.8;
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

<h2>📄 Application Processing</h2>

<table>

<tr>
    <th>Student</th>
    <th>Company</th>
    <th>Role</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<%
List<Map<String, String>> list = (List<Map<String, String>>) request.getAttribute("applications");

if (list != null) {
    for (Map<String, String> row : list) {

        String status = row.get("status");
        String statusClass = "applied";

        if ("SELECTED".equals(status)) statusClass = "selected";
        else if ("REJECTED".equals(status)) statusClass = "rejected";
%>

<tr>

    <td><%= row.get("name") %></td>
    <td><%= row.get("company") %></td>
    <td><%= row.get("role") %></td>

    <td class="status <%= statusClass %>">
        <%= status %>
    </td>

    <td>

        <form action="updateApplication" method="post" style="display:inline;">
            <input type="hidden" name="studentName" value="<%= row.get("name") %>">
            <input type="hidden" name="role" value="<%= row.get("role") %>">
            <input type="hidden" name="status" value="SHORTLISTED">
            <button class="shortlist">Shortlist</button>
        </form>

        <form action="updateApplication" method="post" style="display:inline;">
            <input type="hidden" name="studentName" value="<%= row.get("name") %>">
            <input type="hidden" name="role" value="<%= row.get("role") %>">
            <input type="hidden" name="status" value="REJECTED">
            <button class="reject">Reject</button>
        </form>

        <form action="updateApplication" method="post" style="display:inline;">
            <input type="hidden" name="studentName" value="<%= row.get("name") %>">
            <input type="hidden" name="role" value="<%= row.get("role") %>">
            <input type="hidden" name="status" value="SELECTED">
            <button class="select">Select</button>
        </form>

    </td>

</tr>

<%
    }
}
%>

</table>

</div>

</body>
</html>