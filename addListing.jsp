<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
if (session.getAttribute("role") == null ||
    !"AGENT".equals(session.getAttribute("role"))) {
    response.sendRedirect("../login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Travel Listing</title>

<script>
function changeForm() {
    let type = document.getElementById("type").value;

    document.getElementById("flight").style.display = "none";
    document.getElementById("hotel").style.display = "none";
    document.getElementById("car").style.display = "none";

    if (type === "FLIGHT") document.getElementById("flight").style.display = "block";
    if (type === "HOTEL")  document.getElementById("hotel").style.display = "block";
    if (type === "CAR")    document.getElementById("car").style.display = "block";
}
</script>

</head>
<body>

<h2>Add Travel Listing</h2>

<form action="../addListing" method="post">

    Type:
    <select name="type" id="type" onchange="changeForm()" required>
        <option value="">--Select--</option>
        <option value="FLIGHT">Flight</option>
        <option value="HOTEL">Hotel</option>
        <option value="CAR">Car</option>
    </select><br><br>

    Title:
    <input type="text" name="title" required><br><br>

    <!-- ✈️ FLIGHT -->
    <div id="flight" style="display:none;">
        Source:
        <input type="text" name="flightSource"><br><br>

        Destination:
        <input type="text" name="flightDestination"><br><br>
    </div>

    <!-- 🏨 HOTEL -->
    <div id="hotel" style="display:none;">
        Location:
        <input type="text" name="hotelLocation"><br><br>
    </div>

    <!-- 🚗 CAR -->
    <div id="car" style="display:none;">
        Pickup Location:
        <input type="text" name="carPickup"><br><br>

        Drop Location:
        <input type="text" name="carDrop"><br><br>
    </div>

    Price:
    <input type="number" name="price" required><br><br>

    <input type="submit" value="Add Listing">
</form>

<br>
<a href="agentDashboard.jsp">Back to Dashboard</a>

</body>
</html>
