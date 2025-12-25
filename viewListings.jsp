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
<title>Available Travel Listings</title>
</head>
<body>

<h2>Available Travel Listings</h2>

<table border="1" cellpadding="8">
<tr>
    <th>Type</th>
    <th>Title</th>
    <th>Source</th>
    <th>Destination</th>
    <th>Price</th>
    <th>Action</th>
</tr>

<%
    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM listings WHERE status='APPROVED'"
        );
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
%>
<tr>
    <td><%= rs.getString("type") %></td>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("source") %></td>
    <td><%= rs.getString("destination") %></td>
    <td><%= rs.getDouble("price") %></td>
    <td>
        <a href="../bookListing?id=<%= rs.getInt("id") %>">Book</a>
    </td>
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
