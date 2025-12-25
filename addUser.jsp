<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
    // 🔐 CACHE CONTROL (prevent back button after logout)
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires", 0);

    // 🔐 ADMIN SESSION CHECK
    if (session.getAttribute("role") == null ||
        !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add User</title>

<style>
    body {
        font-family: Arial, sans-serif;
    }
    label {
        display: inline-block;
        width: 100px;
    }
    input, select {
        margin-bottom: 10px;
        padding: 5px;
    }
</style>

</head>
<body>

<h2>Add User (Agent / Traveler)</h2>

<form action="../addUser" method="post">

    <label>Name:</label>
    <input type="text" name="name" required><br>

    <label>Email:</label>
    <input type="email" name="email" required><br>

    <label>Password:</label>
    <input type="password" name="password" required><br>

    <label>Role:</label>
    <select name="role" required>
        <option value="">--Select Role--</option>
        <option value="AGENT">Agent</option>
        <option value="TRAVELER">Traveler</option>
    </select><br>

    <input type="submit" value="Create User">
</form>

<br>

<!-- ✅ SUCCESS / ERROR MESSAGES -->
<%
    if (request.getParameter("success") != null) {
%>
    <p style="color:green;">User created successfully!</p>
<%
    }
    if (request.getParameter("error") != null) {
%>
    <p style="color:red;">Error creating user. Please try again.</p>
<%
    }
%>

<br>
<a href="adminDashboard.jsp">Back to Dashboard</a>

</body>
</html>
