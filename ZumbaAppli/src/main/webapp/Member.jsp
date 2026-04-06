<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ page import="com.example.entity.Member" %>
<%@ page import="com.example.service.MemberService" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Member List</title>
</head>

<body>

<h2>Member Information</h2>

<form action="addMember.jsp">
    <input type="submit" value="Add Member">
</form>

<%
    MemberService service = new MemberService();
    List<Member> members = service.retrieveMembers();

    // Success message (OUTSIDE table)
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
%>
        <h3 style="color:green;"><%= msg %></h3>
<%
        session.removeAttribute("msg");
    }
%>

<h3>List of Members</h3>

<table border="1" cellpadding="8">
<tr>
    <th>Mid</th>
    <th>Name</th>
    <th>Email</th>
    <th>Gender</th>
    <th>DOB</th>
    <th>Slot</th>
    <th>Edit</th>
    <th>Delete</th>
</tr>

<%
    if (members != null && !members.isEmpty()) {
        SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");

        for (Member member : members) {
%>
<tr>
    <td><%= member.getMid() %></td>
    <td><%= member.getName() %></td>
    <td><%= member.getEmail() %></td>
    <td><%= member.getGender() %></td>

    <td>
        <%
            Date dob = member.getDob();
            if (dob != null) {
                out.print(sdf.format(dob));
            } else {
                out.print("N/A");
            }
        %>
    </td>

    <td><%= member.getSlot() %></td>

    <td>
        <a href="editMember.jsp?mid=<%= member.getMid() %>">Edit</a>
    </td>

    <td>
        <a href="deleteMember.jsp?mid=<%= member.getMid() %>"
           onclick="return confirm('Are you sure you want to delete this member?');">
            Delete
        </a>
    </td>
</tr>
<%
        }
    } else {
%>
<tr>
    <td colspan="7" align="center">No members found</td>
</tr>
<%
    }
%>

</table>

<br>
<a href="index.jsp"> home  </a>

</body>
</html>
