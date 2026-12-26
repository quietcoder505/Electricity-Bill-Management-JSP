
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:useBean id="serverTime" class="java.util.Date" />

<!DOCTYPE html>
<html>
<head>
    <title>Electricity Bill Result</title>
</head>
<body>

<h2 align="center">ELECTRICITY BILL REPORT</h2>

<c:set var="consumerNo" value="${param.consumerNo}" />
<c:set var="consumerName" value="${param.consumerName}" />
<c:set var="month" value="${param.month}" />
<c:set var="rate" value="${param.rate}" />

<c:set var="totalUnits" value="0" />

<h3>Consumer Details</h3>

<p>Consumer Number:
    <c:out value="${consumerNo}" />
</p>

<p>Consumer Name:
    <c:out value="${consumerName}" />
</p>

<p>Billing Month:
    <c:out value="${month}" />
</p>

<p>Rate Per Unit: Rs.
    <c:out value="${rate}" />
</p>

<h3>Electricity Consumption Details</h3>

<table border="1" cellpadding="10" cellspacing="0">

<tr>
    <th>Month</th>
    <th>Units Consumed</th>
    <th>Consumption Status</th>
    <th>Bill Amount</th>
</tr>

<c:forEach items="${paramValues.units}" var="u"
           varStatus="s">

    <c:set var="totalUnits"
           value="${totalUnits + u}" />

    <tr>
        <td>Month ${s.count}</td>

        <td>
            <c:out value="${u}" />
        </td>

        <td>
            <c:choose>
                <c:when test="${u >= 300}">
                    High Consumption
                </c:when>
                <c:otherwise>
                    Normal Consumption
                </c:otherwise>
            </c:choose>
        </td>

        <td>
            Rs.
            <fmt:formatNumber
                value="${u * rate}"
                minFractionDigits="2" />
        </td>
    </tr>

</c:forEach>

</table>

<c:set var="averageUnits" value="${totalUnits / 3}" />
<c:set var="totalAmount" value="${totalUnits * rate}" />

<h3>Bill Summary</h3>

<p>Total Units:
    <c:out value="${totalUnits}" />
</p>

<p>Average Monthly Consumption:
    <fmt:formatNumber value="${averageUnits}"
                      maxFractionDigits="2" />
    Units
</p>

<p>Total Electricity Bill: Rs.
    <fmt:formatNumber value="${totalAmount}"
                      minFractionDigits="2" />
</p>

<h3>Consumption Category</h3>

<c:choose>

    <c:when test="${averageUnits >= 500}">
        Very High Consumption
    </c:when>

    <c:when test="${averageUnits >= 300}">
        High Consumption
    </c:when>

    <c:when test="${averageUnits >= 100}">
        Moderate Consumption
    </c:when>

    <c:otherwise>
        Low Consumption
    </c:otherwise>

</c:choose>

<hr>

<footer style="text-align:center;
               background-color:#eeeeee;
               padding:10px;">

    <p>Register Number: 721225ITD02</p>

    <p>Server Date and Time:
        <fmt:formatDate value="${serverTime}"
                        pattern="dd-MM-yyyy HH:mm:ss" />
    </p>

</footer>

</body>
</html>
