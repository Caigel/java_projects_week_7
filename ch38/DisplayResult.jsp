<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Addition Quiz Answer</title>
</head>
<body>
<h2>Addition Quiz Answer</h2>

<%
    int totalCorrect = 0;

    for (int i = 0; i < 10; i++) {
        int n1 = Integer.parseInt(request.getParameter("n1_" + i));
        int n2 = Integer.parseInt(request.getParameter("n2_" + i));
        int correctAnswer = n1 + n2;

        String userAnswerStr = request.getParameter("answer" + i);
        int userAnswer = 0;
        boolean valid = true;
        try {
            userAnswer = Integer.parseInt(userAnswerStr);
        } catch (Exception e) {
            valid = false;
        }

        if (valid && userAnswer == correctAnswer) {
            out.println(n1 + " + " + n2 + " = " + userAnswer + " Correct<br>");
            totalCorrect++;
        } else if (valid) {
            out.println(n1 + " + " + n2 + " = " + userAnswer + " Wrong (correct: " + correctAnswer + ")<br>");
        } else {
            out.println(n1 + " + " + n2 + " = Invalid input (correct: " + correctAnswer + ")<br>");
        }
    }

    out.println("<p>Total correct count is " + totalCorrect + "</p>");
%>

</body>
</html>
