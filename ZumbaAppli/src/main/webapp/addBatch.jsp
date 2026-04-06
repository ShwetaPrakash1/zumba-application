<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert Batch</title>
</head>
<body>
<form action="addBatchController.jsp" method="post">
<h2> Zumba Management Application </h2>

<h3> ( Add members of batch ) </h3>

<br>
    <input type="hidden" name="mid" value="1">
    Name: <input type="text" name="name" required><br><br>
    
    Slot:  
    <select name="slot">
    <option value="">--Select--</option>
    <option value="Morning">Morning</option>
    <option value="Evening">Evening</option>
     </select>
     <br><br>
    
    Time: <input type="text" name="time" required><br><br>

    <input type="submit" value="Add Batch">
</form>

<br>
<a href="Batch.jsp">Back</a>

</body>
</html>