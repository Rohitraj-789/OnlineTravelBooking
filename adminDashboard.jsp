<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
	// 🔐 STEP A: CACHE CONTROL (PREVENT BACK BUTTON ACCESS)
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires", 0);

    // 🔐 STEP B: SESSION + ROLE CHECK (ADMIN ONLY)

    // Session check: only ADMIN allowed
    if (session.getAttribute("role") == null || 
        !session.getAttribute("role").equals("ADMIN")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
    body {
        font-family: Arial, sans-serif;
    }
    ul {
        list-style-type: none;
        padding: 0;
    }
    li {
        margin: 10px 0;
    }
    a {
        text-decoration: none;
        color: #0066cc;
        font-weight: bold;
    }
</style>

</head>
<body>

<h2>Welcome Admin</h2>

<ul>
    <li><a href="addUser.jsp">Add User (Agent / Traveler)</a></li>
    <li><a href="#">Approve Travel Listings</a></li>
    <li><a href="#">View All Bookings</a></li>
    <li><a href="approveListings.jsp">Approve Travel Listings</a></li>
    
</ul>

<br>

<a href="../logout">Logout</a>


</body>
</html>
