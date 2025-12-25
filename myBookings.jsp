<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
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
<title>My Bookings</title>
</head>
<body>

<h2>My Bookings</h2>

<table border="1" cellpadding="8">
<tr>
    <th>Type</th>
    <th>Title</th>
    <th>Source</th>
    <th>Destination</th>
    <th>Price</th>
    <th>Status</th>
</tr>

<%
    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT l.*, b.status FROM bookings b " +
            "JOIN listings l ON b.listing_id = l.id " +
            "WHERE b.user_id=?"
        );

        ps.setInt(1, (int) session.getAttribute("userId"));
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
%>
<tr>
    <td><%= rs.getString("type") %></td>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("source") %></td>
    <td><%= rs.getString("destination") %></td>
    <td><%= rs.getDouble("price") %></td>
    <td><%= rs.getString("status") %></td>
</tr>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

</table>

<br>
<a href="travelerDashboard.jsp">Back</a>

</body>
</html>
