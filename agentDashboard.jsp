<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
    // Allow only AGENT
    if (session.getAttribute("role") == null ||
        !session.getAttribute("role").equals("AGENT")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Agent Dashboard</title>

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

<h2>Welcome Travel Agent</h2>

<ul>
    <li><a href="addListing.jsp">Add Travel Listing</a></li>
    <li><a href="myListings.jsp">View My Listings</a></li>
    <li><a href="trackBookings.jsp">Track Bookings</a></li>
    <li><a href="messages.jsp">Communicate with Users</a></li>
</ul>


<br>

<a href="../logout">Logout</a>


</body>
</html>
