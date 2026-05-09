<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("loggedUser") != null) {
        response.sendRedirect(request.getContextPath() + "/items");
    } else {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
%>
