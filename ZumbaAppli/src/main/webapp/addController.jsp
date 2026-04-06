<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

    <%@ page import="com.example.entity.Member" %>
    <%@ page import="com.example.service.MemberService" %>
    <%@ page import="java.sql.Date" %>
    
<%
MemberService service = new MemberService();
Member member = new Member();

member.setName(request.getParameter("Name"));
member.setEmail(request.getParameter("Email"));
member.setGender(request.getParameter("Gender"));

member.setSlot(request.getParameter("Slot"));

String dobStr = request.getParameter("Dob");
if(dobStr != null && !dobStr.isEmpty()){
    member.setDob(Date.valueOf(dobStr));
}

    //Insert

    int row = service.insertMember(member);

    if (row > 0) {
        session.setAttribute("name", member.getName());
        response.sendRedirect("success.jsp");
    } else {
        out.println("Member insertion not done");
    }
%>