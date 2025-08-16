<%@ page import="com.tictactoe.Sign" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Tic-Tac-Toe</title>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <link href="static/main.css" rel="stylesheet">
    <script src="static/jquery-3.6.0.min.js"></script>
</head>
<body>
<hr>

<h1>Tic-Tac-Toe</h1>

<div class="field">
    <c:forEach var="i" begin="0" end="8">
        <a href="/logic?click=${i}">
            <div class="block back-color-${data.get(i).getSign()}">${data.get(i).getSign()}</div>
        </a>
    </c:forEach>
</div>

<hr>
<c:set var="CROSSES" value="<%=Sign.CROSS%>"/>
<c:set var="NOUGHTS" value="<%=Sign.NOUGHT%>"/>

<c:choose>
    <c:when test="${winner == CROSSES}">
        <h3>CROSSES WIN!</h3>
    </c:when>
    <c:when test="${winner == NOUGHTS}">
        <h3>NOUGHTS WIN!</h3>
    </c:when>
    <c:when test="${draw}">
        <h3>IT'S A DRAW</h3>
    </c:when>
</c:choose>

<c:if test="${winner == CROSSES || winner == NOUGHTS || draw}">
    <button onclick="restart()">Start again</button>
</c:if>

<script>
    function restart() {
        $.ajax({
            url: '/restart',
            type: 'POST',
            contentType: 'application/json;charset=UTF-8',
            async: false,
            success: function () {
                location.reload();
            }
        });
    }
</script>

</body>
</html>