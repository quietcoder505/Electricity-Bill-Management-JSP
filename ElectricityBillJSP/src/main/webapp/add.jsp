
<%@ page import="in.kit.wad.model.Consumer" %>
<%@ page import="in.kit.wad.dao.ConsumerDAO" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.sql.SQLException" %>

<%
    request.setCharacterEncoding("UTF-8");

    String consumerNo = request.getParameter("consumerNo");
    String billMonth = request.getParameter("billMonth");

    int units = Integer.parseInt(request.getParameter("units"));
    double tariff = Double.parseDouble(request.getParameter("tariff"));

    double amount = units * tariff;

    Consumer consumer = new Consumer(
        consumerNo, units, tariff, billMonth, amount
    );

    boolean saved = false;
    String errorMessage = "";

    try {
        ConsumerDAO dao = new ConsumerDAO();
        dao.insertConsumer(consumer);
        saved = true;
    } catch (SQLException e) {
        errorMessage = e.getMessage();
        application.log("Error saving consumer record", e);
    }

    DecimalFormat df = new DecimalFormat("0.00");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Electricity Bill Result</title>
</head>
<body>

    <h2>Electricity Bill Management System</h2>

    <% if (saved) { %>

        <h3>Consumer Record Saved Successfully!</h3>

        <p>Consumer Number: <%= consumerNo %></p>
        <p>Units Consumed: <%= units %></p>
        <p>Tariff Per Unit: Rs. <%= df.format(tariff) %></p>
        <p>Billing Month: <%= billMonth %></p>

        <h3>Total Bill Amount: Rs. <%= df.format(amount) %></h3>

        <a href="add.html">Add Another Consumer</a>
        <br><br>
        <a href="list.jsp">View All Consumer Records</a>

    <% } else { %>

        <h3>Unable to Save Consumer Record</h3>
        <p>Please check your database connection and table.</p>
        <p>Error: <%= errorMessage %></p>

        <a href="add.html">Go Back</a>

    <% } %>

    <hr>
    <p>Register Number: 721225ITDA02</p>
    <p>Server Date and Time: <%= new java.util.Date() %></p>

</body>
</html>
s