<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TalentBridge | Login</title>

<style>
body {
    margin:0;
    font-family:'Segoe UI', Arial;
    background:#f3f2ef;
}

/* NAVBAR */
.navbar {
    background:white;
    padding:15px 40px;
    font-size:22px;
    font-weight:bold;
    color:#0a66c2;
    border-bottom:1px solid #ddd;
}

/* CENTER BOX */
.container {
    display:flex;
    justify-content:center;
    align-items:center;
    height:80vh;
}

/* CARD */
.card {
    width:350px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

/* TITLE */
.title {
    font-size:26px;
    font-weight:bold;
    margin-bottom:5px;
}

.subtitle {
    font-size:14px;
    color:#666;
    margin-bottom:20px;
}

/* INPUT */
input {
    width:100%;
    padding:10px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:14px;
}

/* BUTTON */
button {
    width:100%;
    padding:10px;
    background:#0a66c2;
    color:white;
    border:none;
    border-radius:20px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
}

button:hover {
    background:#004182;
}

/* ERROR */
.error {
    color:red;
    text-align:center;
    margin-bottom:10px;
}

/* REGISTER */
.register {
    text-align:center;
    margin-top:15px;
    font-size:14px;
}

.register a {
    color:#0a66c2;
    text-decoration:none;
    font-weight:bold;
}
</style>

</head>

<body>

<!-- 🔥 NAVBAR WITH APP NAME -->
<div class="navbar">
    TalentBridge
</div>

<div class="container">

<div class="card">

    <div class="title">Sign in</div>
    <div class="subtitle">Stay updated with opportunities</div>

    <%
    String error = request.getParameter("error");
    if (error != null) {
    %>
        <div class="error">Invalid email or password</div>
    <%
    }
    %>

    <form action="login" method="post">

        <input type="email" name="email" placeholder="Email" required>

        <input type="password" name="password" placeholder="Password" required>

        <button type="submit">Sign in</button>

    </form>

    <div class="register">
        New to TalentBridge? <a href="register.jsp">Join now</a>
    </div>

</div>

</div>

</body>
</html>