
<%@ page import="java.util.List" %>
<%@ page import="in.kit.wad.model.Consumer" %>
<%@ page import="in.kit.wad.dao.ConsumerDAO" %>
<%@ page import="java.sql.SQLException" %>

<%
    List<Consumer> consumers = null;
    String errorMessage = "";

    try {
        ConsumerDAO dao = new ConsumerDAO();
        consumers = dao.getAllConsumers();
    } catch (SQLException e) {
        errorMessage = e.getMessage();
        application.log("Error retrieving consumer records", e);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Consumer Records</title>
</head>
<body>

    <h2>Electricity Bill Management System</h2>
    <h3>All Consumer Records</h3>

    <% if (consumers != null) { %>

        <table border="1" cellpadding="10">

            <tr>
                <th>ID</th>
                <th>Consumer Number</th>
                <th>Units</th>
                <th>Tariff Per Unit</th>
                <th>Billing Month</th>
                <th>Total Amount</th>
            </tr>

            <% for (Consumer c : consumers) { %>

                <tr>
                    <td><%= c.getId() %></td>
                    <td><%= c.getConsumerNo() %></td>
                    <td><%= c.getUnits() %></td>
                    <td><%= c.getTariff() %></td>
                    <td><%= c.getBillMonth() %></td>
                    <td><%= c.getAmount() %></td>
                </tr>

            <% } %>

        </table>

        <% if (consumers.isEmpty()) { %>
            <p>No consumer records have been added yet.</p>
        <% } %>

    <% } else { %>

        <p>Unable to retrieve records from the database.</p>
        <p>Error: <%= errorMessage %></p>

    <% } %>

    <br>
    <a href="add.html">Add New Consumer</a>

    <hr>
    <p>Register Number: 721225ITDA02</p>
    <p>Server Date and Time: <%= new java.util.Date() %></p>

</body>
</html>
