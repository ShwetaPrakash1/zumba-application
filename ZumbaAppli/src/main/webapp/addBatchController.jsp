<%@ page import="com.example.entity.Batch" %>
<%@ page import="com.example.service.BatchService" %>

<%
    // Read parameters
    String midStr = request.getParameter("mid");
    String name = request.getParameter("name");
    String slot = request.getParameter("slot");
    String time = request.getParameter("time");

   
    Batch batch = new Batch();
    batch.setName(name);
    batch.setSlot(slot);
    batch.setTime(time);

    BatchService service = new BatchService();
    Boolean status = service.addBatch(batch);

    
  if (status) {
        session.setAttribute("msg", "Batch updated successfully");
        response.sendRedirect("Batch.jsp");
    } else {
        out.println("Batch not added");
    }
    %>
