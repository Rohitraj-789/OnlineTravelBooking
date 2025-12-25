<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%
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
<title>Approve Listings</title>

<style>
    table {
        border-collapse: collapse;
        width: 100%;
    }
    th, td {
        border: 1px solid black;
        padding: 8px;
        text-align: center;
    }
</style>

</head>
<body>

<h2>Pending Travel Listings</h2>

<table>
<tr>
    <th>ID</th>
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
            "SELECT * FROM listings WHERE status='PENDING'"
        );
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("type") %></td>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("source") %></td>
    <td><%= rs.getString("destination") %></td>
    <td><%= rs.getDouble("price") %></td>
    <td>
        <a href="../approveListing?id=<%= rs.getInt("id") %>&action=APPROVED">Approve</a>
        |
        <a href="../approveListing?id=<%= rs.getInt("id") %>&action=REJECTED">Reject</a>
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
<a href="adminDashboard.jsp">Back to Dashboard</a>

</body>
</html>
