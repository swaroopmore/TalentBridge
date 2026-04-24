<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TalentBridge | Reports</title>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>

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

/* CONTAINER */
.container {
    width:90%;
    margin:30px auto;
}

/* BUTTON */
.pdf-btn {
    background:#0a66c2;
    color:white;
    border:none;
    padding:10px 18px;
    border-radius:6px;
    cursor:pointer;
    margin-bottom:20px;
    font-weight:bold;
}

.pdf-btn:hover {
    background:#004182;
}

/* GRID */
.grid {
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:20px;
}

/* CARD */
.card {
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 2px 8px rgba(0,0,0,0.1);
}

/* CHART */
canvas {
    max-height:250px !important;
}

/* TABLE */
table {
    width:100%;
    border-collapse:collapse;
}

th {
    text-align:left;
    padding:10px;
    background:#f3f2ef;
}

td {
    padding:10px;
    border-top:1px solid #eee;
}

tr:hover {
    background:#fafafa;
}

/* MEDALS */
.gold { color:#d4af37; font-weight:bold; }
.silver { color:#aaa; font-weight:bold; }
.bronze { color:#cd7f32; font-weight:bold; }

</style>
</head>

<body>

<div class="navbar">
    <div class="logo">TalentBridge</div>
</div>

<div class="container">

<h2>📊 Reports Dashboard</h2>

<button onclick="downloadPDF()" class="pdf-btn">📄 Download Report</button>

<div id="reportContent">

<div class="grid">

<!-- GRAPH 1 -->
<div class="card">
<h3>🏢 Selected Students per Company</h3>
<canvas id="chart1"></canvas>
</div>

<!-- GRAPH 2 -->
<div class="card">
<h3>📌 Applications per Internship</h3>
<canvas id="chart2"></canvas>
</div>

<!-- TOP STUDENTS -->
<div class="card">
<h3>🏆 Top Students</h3>

<table>
<tr>
<th>Rank</th>
<th>Name</th>
<th>Score</th>
<th>%</th>
</tr>

<%
List<Map<String,String>> r3 = (List<Map<String,String>>) request.getAttribute("report3");

int rank = 1;

for (Map<String,String> row : r3) {

    int score = Integer.parseInt(row.get("score"));
    int percentage = (score * 100) / 30;
%>

<tr>

<td>
<% if(rank == 1){ %>
<span class="gold">🥇</span>
<% } else if(rank == 2){ %>
<span class="silver">🥈</span>
<% } else if(rank == 3){ %>
<span class="bronze">🥉</span>
<% } else { %>
<%= rank %>
<% } %>
</td>

<td><%= row.get("name") %></td>

<td><%= score %> / 30</td>

<td><%= percentage %>%</td>

</tr>

<%
rank++;
}
%>

</table>
</div>

<!-- LOGS -->
<div class="card">
<h3>⚠️ Suspicious Activity Logs</h3>

<table>
<tr><th>User</th><th>Action</th><th>Time</th></tr>

<%
List<Map<String,String>> r4 = (List<Map<String,String>>) request.getAttribute("report4");

for (Map<String,String> row : r4) {
%>
<tr>
<td><%= row.get("user") %></td>
<td><%= row.get("action") %></td>
<td><%= row.get("time") %></td>
</tr>
<% } %>

</table>
</div>

</div>
</div>

</div>

<!-- CHART SCRIPT -->
<script>

const labels1 = [
<%
List<Map<String,String>> r1 = (List<Map<String,String>>) request.getAttribute("report1");
for (Map<String,String> row : r1) {
%>
"<%= row.get("company") %>",
<% } %>
];

const data1 = [
<%
for (Map<String,String> row : r1) {
%>
<%= row.get("count") %>,
<% } %>
];

const labels2 = [
<%
List<Map<String,String>> r2 = (List<Map<String,String>>) request.getAttribute("report2");
for (Map<String,String> row : r2) {
%>
"<%= row.get("role") %>",
<% } %>
];

const data2 = [
<%
for (Map<String,String> row : r2) {
%>
<%= row.get("count") %>,
<% } %>
];

new Chart(document.getElementById("chart1"), {
    type: "bar",
    data: {
        labels: labels1,
        datasets: [{
            label: "Selected",
            data: data1
        }]
    }
});

new Chart(document.getElementById("chart2"), {
    type: "bar",
    data: {
        labels: labels2,
        datasets: [{
            label: "Applications",
            data: data2
        }]
    }
});

</script>

<!-- PDF -->
<script>
async function downloadPDF() {

    const { jsPDF } = window.jspdf;
    const element = document.getElementById("reportContent");

    const canvas = await html2canvas(element, { scale: 2 });
    const imgData = canvas.toDataURL("image/png");

    const pdf = new jsPDF("p", "mm", "a4");

    const imgWidth = 210;
    const imgHeight = canvas.height * imgWidth / canvas.width;

    pdf.text("TalentBridge Report", 70, 10);
    pdf.addImage(imgData, "PNG", 0, 20, imgWidth, imgHeight);

    pdf.save("TalentBridge_Report.pdf");
}
</script>

</body>
</html>