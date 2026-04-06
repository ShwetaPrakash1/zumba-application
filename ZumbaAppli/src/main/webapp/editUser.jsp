<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.example.entity.Member" %>
<%@ page import="com.example.service.MemberService" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>

<%
MemberService service = new MemberService();

/* ---------- UPDATE LOGIC ---------- */
if ("POST".equalsIgnoreCase(request.getMethod())) {

    int mid = Integer.parseInt(request.getParameter("mid"));
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String gender = request.getParameter("gender");
    String slot = request.getParameter("slot");

    Date dob = null;
    try {
        dob = new SimpleDateFormat("yyyy-MM-dd")
                .parse(request.getParameter("dob"));
    } catch (Exception e) {}

    Member m = new Member();
    m.setMid(mid);
    m.setName(name);
    m.setEmail(email);
    m.setGender(gender);
    m.setSlot(slot);
    
    try {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        java.util.Date utilDate = sdf.parse(request.getParameter("dob"));
        java.sql.Date sqlDate = new java.sql.Date(utilDate.getTime());
        m.setDob(sqlDate);
    } catch (Exception e) {
        e.printStackTrace();
    }


    service.updateMember(m);

    session.setAttribute("msg", "Profile updated successfully!");
    response.sendRedirect("user.jsp?msg=updated");

    return;
}

/* ---------- LOAD USER ---------- */
int mid = Integer.parseInt(request.getParameter("mid"));
Member member = service.getMember(mid);

SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit User</title>
</head>
<body>

<h2>Edit User Details</h2>

<form method="post">

    <input type="hidden" name="mid" value="<%= member.getMid() %>">

    Name:<br>
    <input type="text" name="name"
           value="<%= member.getName() %>" required><br><br>

    Email:<br>
    <input type="email" name="email"
           value="<%= member.getEmail() %>" required><br><br>

    Gender:<br>
    <select name="gender">
        <option <%= "Male".equals(member.getGender())?"selected":"" %>>Male</option>
        <option <%= "Female".equals(member.getGender())?"selected":"" %>>Female</option>
    </select><br><br>

    DOB:<br>
    <input type="date" name="dob"
           value="<%= member.getDob()!=null ? sdf.format(member.getDob()) : "" %>"><br><br>

    Slot (used as password):<br>
    <input type="text" name="slot"
           value="<%= member.getSlot() %>" required><br><br>

    <input type="submit" formaction="user.jsp"value="Update">

</form>

<br>
<a href="user.jsp">Home</a>


</body>
</html>
    