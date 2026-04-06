<%@ page import="com.example.entity.Member" %>
<%@ page import="com.example.service.MemberService" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>

<%
String username = request.getParameter("login");
String password = request.getParameter("password");

MemberService service = new MemberService();
Member member = null;

Integer sessionMid = (Integer) session.getAttribute("userMid");

/* Already logged in */
if (sessionMid != null) {
    member = service.getMember(sessionMid);

    if (member == null) {
        session.invalidate();
        response.sendRedirect("index.jsp");
        return;
    }
}
/* New login */
else if (username != null && password != null) {

    member = service.validateUser(username, password);

    if (member != null) {
        session.setAttribute("userMid", member.getMid());
    } else {
%>
        <h3 style="color:red;">Invalid Username or Password</h3>
        <a href="index.jsp">Back to Login</a>
<%
        return;
    }
}
else {
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>

</head>
<body>

<h2>Welcome, <%= member.getName() %></h2>

<table border="1" cellpadding="8">
    <tr>
        <th>MID</th>
        <td><%= member.getMid() %></td>
    </tr>
    <tr>
        <th>Name</th>
        <td><%= member.getName() %></td>
    </tr>
    <tr>
        <th>Email</th>
        <td><%= member.getEmail() %></td>
    </tr>
    <tr>
        <th>Gender</th>
        <td><%= member.getGender() %></td>
    </tr>
    <tr>
        <th>DOB</th>
        <td>
            <%
                Date dob = member.getDob();
                if (dob != null) {
                    SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
                    out.print(sdf.format(dob));
                } else {
                    out.print("N/A");
                }
            %>
        </td>
    </tr>
    <tr>
        <th>Slot</th>
        <td><%= member.getSlot() %></td>
    </tr>
</table>

<br>
<a href="editUser.jsp?mid=<%= member.getMid() %>">Edit </a>
<br><br>

</body>
</html>
