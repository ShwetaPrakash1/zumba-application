<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title> Add Member</title>
</head>
<body>
<h1> New user registered here / add member </h1>

<form action="addController.jsp" method="post">

    
    Name: <input type="text" name="Name"><br><br>
    Email: <input type="text" name="Email"><br><br>
    Gender: 
    <select name="Gender">
    <option value="">--Select--</option>
    <option value="Male">Male</option>
    <option value="Female">Female</option>
</select>
   <br><br>
    DOB: <input type="date" name="Dob"><br><br>
    Slot: 
    <select name="Slot">
    <option value="">--Select--</option>
    <option value="Morning">Morning</option>
    <option value="Evening">Evening</option>
    </select>
 <br><br>

    <input type="submit" value="Register">
</form>
<br><br>
<a href="Member.jsp">Back to Member List</a>

</body>
</html>
