<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.example.entity.Batch" %>
<%@ page import="com.example.service.BatchService" %>


<%
    String name    = request.getParameter("name");
    String slot    = request.getParameter("slot");
    String time    = request.getParameter("time");
    String midStr  = request.getParameter("mid");


    if (midStr == null || midStr.trim().isEmpty()) {
        out.println("<h3 style='color:red;'>Batch ID is missing</h3>");
        return;
    }
    

    Batch batch = new Batch();
    batch.setMid(Integer.parseInt(midStr));
    batch.setName(name);
    batch.setSlot(slot);
    batch.setTime(time);

    BatchService service = new BatchService();
    int result = service.updateBatch(batch);


    if (result > 0) {
        session.setAttribute("msg", "Batch updated successfully");
        response.sendRedirect("successful.jsp");
        return;
    } else {
        out.println("Update not done");
    }
%>

