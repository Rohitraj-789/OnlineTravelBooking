<%@ page import="java.sql.*,util.DBConnection" %>

<%
if (session.getAttribute("role") == null ||
    !session.getAttribute("role").equals("AGENT")) {
    response.sendRedirect("../login.jsp");
    return;
}
%>

<h2>My Travel Listings</h2>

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
int agentId = (int) session.getAttribute("userId");

Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM listings WHERE agent_id=?"
);
ps.setInt(1, agentId);

ResultSet rs = ps.executeQuery();
while(rs.next()){
%>
<tr>
    <td><%=rs.getString("type")%></td>
    <td><%=rs.getString("title")%></td>
    <td><%=rs.getString("source")%></td>
    <td><%=rs.getString("destination")%></td>
    <td><%=rs.getDouble("price")%></td>
    <td><%=rs.getString("status")%></td>
</tr>
<%
}
%>
</table>

<br>
<a href="agentDashboard.jsp">Back</a>
