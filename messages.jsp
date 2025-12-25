<%
if (session.getAttribute("role") == null ||
    !session.getAttribute("role").equals("AGENT")) {
    response.sendRedirect("../login.jsp");
    return;
}
%>

<h2>Communicate with Users</h2>

<p>This module allows agents to communicate with travelers.</p>

<form>
    Message:<br>
    <textarea rows="5" cols="40"></textarea><br><br>
    <input type="submit" value="Send">
</form>

<p><i>(Messaging feature is demo-based for academic project)</i></p>

<br>
<a href="agentDashboard.jsp">Back</a>
