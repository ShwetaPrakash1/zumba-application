<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="com.example.entity.Batch" %>
<%@ page import="com.example.service.BatchService" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Batch</title>
</head>

<body>
<%
    String midStr = request.getParameter("mid");

    if (midStr == null) {
        out.println("Batch Mid missing");
        return;
    }

    int mid = Integer.parseInt(midStr);
    BatchService service = new BatchService();
    Batch batch = service.getBatch(mid);

    if (batch == null) {
        out.println("Batch not found");
        return;
    }
%>

<h2>Edit Batch</h2>

<form action="updateBatchController.jsp" method="post">

<input type="hidden" name="mid" value="<%=batch.getMid()%>">

Name:
<input type="text" name="name" value="<%=batch.getName()%>" required><br><br>

Slot:
  <select name="slot" required>
    <option value="">--Select--</option>
    <option value="Morning" <%= "Morning".equals(batch.getSlot()) ? "selected" : "" %>>Morning</option>
    <option value="Evening" <%= "Evening".equals(batch.getSlot()) ? "selected" : "" %>>Evening</option>
</select>
<br> <br>

Time:
<input type="text" name="time" value="<%=batch.getTime()%>" required><br><br>

<input type="submit" value="Update">
</form>

<a href="Batch.jsp">Back to Batch List</a>


</body>
</html>
