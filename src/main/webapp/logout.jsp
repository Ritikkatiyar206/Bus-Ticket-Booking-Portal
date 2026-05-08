<%
    // Session destroy
    session.invalidate();

    // Redirect to login page
    response.sendRedirect("login.jsp");
%>
