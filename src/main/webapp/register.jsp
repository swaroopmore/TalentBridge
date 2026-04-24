<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TalentBridge | Register</title>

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

/* MAIN LAYOUT */
.container {
    display:flex;
    height:90vh;
}

/* LEFT SIDE */
.left {
    width:50%;
    background:#ffffff;
    display:flex;
    flex-direction:column;
    justify-content:center;
    padding:60px;
}

.left h1 {
    font-size:40px;
    color:#0a66c2;
    margin-bottom:10px;
}

.left p {
    color:#555;
    line-height:1.6;
}

/* RIGHT SIDE */
.right {
    width:50%;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* FORM CARD */
.form-box {
    width:420px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

/* GRID FORM */
.form-grid {
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:15px;
}

.form-grid input {
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
}

/* FULL WIDTH FIELD */
.full {
    grid-column:span 2;
}

/* BUTTON */
button {
    width:100%;
    padding:10px;
    margin-top:15px;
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

/* BACK LINK */
.back {
    text-align:center;
    margin-top:15px;
}

.back a {
    color:#0a66c2;
    text-decoration:none;
    font-weight:bold;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    TalentBridge
</div>

<div class="container">

    <!-- LEFT SIDE (UNCHANGED STRUCTURE) -->
    <div class="left">
        <h1>Create Account</h1>

        <p>
            Join TalentBridge and unlock internship opportunities.
            Apply for internships, take assessments, and track your progress — all in one platform.
        </p>
    </div>

    <!-- RIGHT SIDE FORM -->
    <div class="right">

        <div class="form-box">

            <form action="register" method="post">

                <div class="form-grid">

                    <input type="text" name="name" placeholder="Name" required>

                    <input type="email" name="email" placeholder="Email" required>

                    <input type="password" name="password" placeholder="Password" required>

                    <input type="text" name="course" placeholder="Course" required>

                    <input type="number" step="0.1" name="cgpa" placeholder="CGPA" required>

                    <input type="text" name="phone" placeholder="Phone" required>

                </div>

                <button type="submit">Register</button>

            </form>

            <div class="back">
                <a href="login.jsp">Back to Login</a>
            </div>

        </div>

    </div>

</div>

</body>
</html>