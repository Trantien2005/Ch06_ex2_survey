<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Survey Result</title>
    <link rel="stylesheet" href="main.css">
</head>
<body>
<div class="thanks-box">
    <h1>🎉Thanks for taking our survey!!!</h1>
    <p class="subtitle">We appreciate your time for completing this survey. Here’s the information you provided:</p>

    <p><label>Email:</label> ${user.email}</p>
    <p><label>First Name:</label> ${user.firstName}</p>
    <p><label>Last Name:</label> ${user.lastName}</p>
    <p><label>Heard From:</label> ${user.heardFrom}</p>
    <p><label>Updates:</label> 
        <c:choose>
            <c:when test="${user.wantsUpdates == 'Yes'}">
                <span class="yes">Yes</span>
            </c:when>
            <c:otherwise>
                <span class="no">No</span>
            </c:otherwise>
        </c:choose>
    </p>
    <c:if test="${user.wantsUpdates == 'Yes'}">
        <p><label>Contact Via:</label> ${user.contactVia}</p>
    </c:if>
</div>
</body>
</html>
