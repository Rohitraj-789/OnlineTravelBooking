<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
	// 🔐 STEP A: CACHE CONTROL (PREVENT BACK BUTTON ACCESS)
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires", 0);

    // 🔐 STEP B: SESSION + ROLE CHECK (ADMIN ONLY)
	
    if (session.getAttribute("role") == null ||
        !session.getAttribute("role").equals("TRAVELER")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Traveler Dashboard</title>
</head>
<body>

<h2>Welcome Traveler</h2>

<ul>
    <li><a href="viewListings.jsp">View & Book Travel</a></li>
    <li><a href="myBookings.jsp">My Bookings</a></li>
</ul>

<br>
<a href="../logout">Logout</a>


</body>
</html>
