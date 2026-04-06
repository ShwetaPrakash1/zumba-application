<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.example.entity.Member" %>
<%@ page import="com.example.service.MemberService" %>
<%@ page import="java.sql.Date" %>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Member</title>
</head>

<body>

<%
    String midStr = request.getParameter("mid");

    if (midStr == null) {
        out.println("Member ID missing");
        return;
    }

    int mid = Integer.parseInt(midStr);
    MemberService service = new MemberService();
    Member member = service.getMember(mid);

    if (member == null) {
        out.println("Member not found");
        return;
    }
%>

<h2>Edit Member</h2>

<form action="updateMemberController.jsp" method="post">

    <input type="hidden" name="mid" value="<%= member.getMid() %>">

    Name:
    <input type="text" name="name"
           value="<%= member.getName() %>" required><br><br>

    Email:
    <input type="email" name="email"
           value="<%= member.getEmail() %>" required><br><br>

    Gender:
   <select name="gender" required>
    <option value="">--Select--</option>
    <option value="Male" <%= "Male".equals(member.getGender()) ? "selected" : "" %>>Male</option>
    <option value="Female" <%= "Female".equals(member.getGender()) ? "selected" : "" %>>Female</option>
</select>
<br><br>

    Dob:
    <input type="date" name="dob"
           value="<%= member.getDob() %>" required><br><br>
           
    Slot:
    <select name="slot" required>
    <option value="">--Select--</option>
    <option value="Morning" <%= "Morning".equals(member.getSlot()) ? "selected" : "" %>>Morning</option>
    <option value="Evening" <%= "Evening".equals(member.getSlot()) ? "selected" : "" %>>Evening</option>
</select>
<br><br>
           

    <input type="submit" value="Update">

</form>

<br>
<a href="Member.jsp">Back to Member List</a>

</body>
</html>
