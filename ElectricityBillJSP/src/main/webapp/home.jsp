
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Electricity Consumer Home</title>
</head>

<body>

    <h2>Electricity Consumer Home Page</h2>

    <h3>Option A - Session Management</h3>

    <% if (session.getAttribute("username") != null) { %>

        <h2>Welcome, ${sessionScope.username}!</h2>

        <p>Your Billing Month:
            ${sessionScope.month}
        </p>

    <% } else { %>

        <h2>Hello, Guest!</h2>

        <a href="login.html">Please Login</a>

    <% } %>

    <hr>

    <p>
        Register No: 721225ITDA02
        <br><br>
        Server Time: <%= new java.util.Date() %>
    </p>

</body>
</html>
