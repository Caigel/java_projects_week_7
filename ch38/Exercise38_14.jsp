<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Addition Quiz</title>
</head>
<body>
<h2>Addition Quiz</h2>

<form action="DisplayResult.jsp" method="post">
    <%
        Random rand = new Random();
        for (int i = 0; i < 10; i++) {
            int n1 = rand.nextInt(50);
            int n2 = rand.nextInt(50);
    %>
            <%= n1 %> + <%= n2 %> =
            <input type="text" name="answer<%= i %>" size="5">
            <input type="hidden" name="n1_<%= i %>" value="<%= n1 %>">
            <input type="hidden" name="n2_<%= i %>" value="<%= n2 %>">
            <br>
    <%
        }
    %>
    <br>
    <input type="submit" value="Submit">
    <p>Click the browser's Refresh button to get a new quiz.</p>
</form>

</body>
</html>
