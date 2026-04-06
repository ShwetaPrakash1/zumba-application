<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="com.example.service.MemberService" %>

<%
    int mid = Integer.parseInt(request.getParameter("mid"));

    MemberService service = new MemberService();
    int row = service.deleteMember(mid);

    if(row > 0){
        response.sendRedirect("Member.jsp");
    } else {
        out.println("Delete failed");
    }
%>
    