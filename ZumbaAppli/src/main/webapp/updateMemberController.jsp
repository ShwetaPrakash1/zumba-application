<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.example.entity.Member" %>
<%@ page import="com.example.service.MemberService" %>
<%@ page import="java.sql.Date" %>

<%
    String midStr  = request.getParameter("mid");
    String name    = request.getParameter("name");
    String email   = request.getParameter("email");
    String gender  = request.getParameter("gender");
    String slot    = request.getParameter("slot");
    String dobStr  = request.getParameter("dob");

    if (midStr == null || midStr.trim().isEmpty()) {
        out.println("<h3 style='color:red;'>Member ID is missing</h3>");
        return;
    }

    Member member = new Member();
    member.setMid(Integer.parseInt(midStr));
    member.setName(name);
    member.setEmail(email);
    member.setGender(gender);
    member.setSlot(slot);

    if (dobStr != null && !dobStr.trim().isEmpty()) {
        member.setDob(Date.valueOf(dobStr));
    }

    MemberService service = new MemberService();
    int result = service.updateMember(member);

    if (result > 0) {
        session.setAttribute("msg", "Member updated successfully");
        response.sendRedirect("Member.jsp");
        return;
    } else {
        out.println("Update not done");
    }
%>
