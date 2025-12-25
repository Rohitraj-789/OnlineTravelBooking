<%@ page import="java.sql.*,util.DBConnection" %>

<%
if (session.getAttribute("role") == null ||
    !session.getAttribute("role").equals("AGENT")) {
    response.sendRedirect("../login.jsp");
    return;
}
%>

<h2>Track Bookings</h2>

<table border="1" cellpadding="8">
<tr>
    <th>Traveler</th>
    <th>Listing</th>
    <th>Type</th>
    <th>Status</th>
</tr>

<%
int agentId = (int) session.getAttribute("userId");

Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT u.name, l.title, l.type, b.status " +
    "FROM bookings b " +
    "JOIN listings l ON b.listing_id = l.id " +
    "JOIN users u ON b.user_id = u.id " +
    "WHERE l.agent_id=?"
);
ps.setInt(1, agentId);

ResultSet rs = ps.executeQuery();
while(rs.next()){
%>
<tr>
    <td><%=rs.getString(1)%></td>
    <td><%=rs.getString(2)%></td>
    <td><%=rs.getString(3)%></td>
    <td><%=rs.getString(4)%></td>
</tr>
<%
}
%>
</table>

<br>
<a href="agentDashboard.jsp">Back</a>
