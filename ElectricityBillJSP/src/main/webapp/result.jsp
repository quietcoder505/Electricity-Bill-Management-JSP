
<%@ page import="java.util.Date" %>

<%!
    // Method to calculate 5% GST
    double calculateGST(double amount) {
        return amount * 0.05;
    }
%>

<%
    // Get values from bill.html
    String consumer = request.getParameter("consumer");
    String priceValue = request.getParameter("price");
    String quantityValue = request.getParameter("quantity");

    // Convert string values into numbers
    double price = Double.parseDouble(priceValue);
    int quantity = Integer.parseInt(quantityValue);

    // Calculate electricity bill
    double amount = price * quantity;

    // Calculate GST
    double gst = calculateGST(amount);

    // Calculate total
    double total = amount + gst;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Electricity Bill Result</title>

    <style>
        body {
            font-family: Arial;
            background-color: #eef2f7;
            padding: 40px;
        }

        .container {
            background: white;
            width: 450px;
            margin: auto;
            padding: 25px;
            border-radius: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        td {
            border: 1px solid #999;
            padding: 10px;
        }

        td:first-child {
            background-color: #dce7f1;
            font-weight: bold;
        }

        .footer {
            margin-top: 20px;
            border-top: 1px solid #ddd;
            padding-top: 10px;
            font-size: 12px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Electricity Bill Details</h2>

    <table>

        <tr>
            <td>Consumer Number</td>
            <td><%= consumer %></td>
        </tr>

        <tr>
            <td>Tariff per Unit</td>
            <td>Rs. <%= String.format("%.2f", price) %></td>
        </tr>

        <tr>
            <td>Units Consumed</td>
            <td><%= quantity %></td>
        </tr>

        <tr>
            <td>Amount</td>
            <td>Rs. <%= String.format("%.2f", amount) %></td>
        </tr>

        <tr>
            <td>GST (5%)</td>
            <td>Rs. <%= String.format("%.2f", gst) %></td>
        </tr>

        <tr>
            <td>Total Bill</td>
            <td><b>Rs. <%= String.format("%.2f", total) %></b></td>
        </tr>

    </table>

    <div class="footer">
        Register No: 721225ITDA02
        <br><br>
        Server Time: <%= new Date() %>
    </div>

</div>

</body>
</html>
