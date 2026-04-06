<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title> Zumba  </title>
</head>


<body> 
<h2> Zumba Management Application </h2>

<a href="index.jsp">Home</a> 

<a href="Batch.jsp">Batches</a> 

<a href="Member.jsp">Members</a> <br> <br>



<%="Welcome to Zumba Admin portal "+request.getParameter("login")  %>

</body>
</html>