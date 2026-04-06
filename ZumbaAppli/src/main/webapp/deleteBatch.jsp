<%@ page import="com.example.service.BatchService" %>

<%
    String bidStr = request.getParameter("mid");

    if (bidStr != null) {
        int mid = Integer.parseInt(bidStr);

        BatchService service = new BatchService();
        service.deleteBatch(mid);
    }

    response.sendRedirect("Batch.jsp");
%>
