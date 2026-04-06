<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.example.entity.Batch" %>
<%@ page import="com.example.service.BatchService" %>

<%
    String midStr = request.getParameter("mid");

    if (midStr == null || midStr.isEmpty() ) {
        out.println("MID missing");
        return;
    }

    int mid = Integer.parseInt(midStr);

    BatchService service = new BatchService();
    Batch batch = service.getBatch(mid);

    if (batch == null) {
        out.println("Batch not found in database");
        return;
    }

    // VERY IMPORTANT
    request.setAttribute("batch", batch);
    RequestDispatcher rd = request.getRequestDispatcher("editBatch.jsp");
    rd.forward(request, response);
%>