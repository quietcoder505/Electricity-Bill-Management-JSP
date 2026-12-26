
<%
    // Get values from login.html
    String username = request.getParameter("username");
    String month = request.getParameter("month");

    // Store values in session
    session.setAttribute("username", username);
    session.setAttribute("month", month);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Details Saved</title>
</head>

<body>

    <h2>Details Saved Successfully!</h2>

    <p>Your login details have been saved.</p>

    <a href="home.jsp">Go to Home Page</a>

    <hr>

    <p>
        Register No: 721225ITDA02
        <br><br>
        Server Time: <%= new java.util.Date() %>
    </p>

</body>
</html>
