<%-- 
    Document   : Request2
    Created on : 12 Sep, 2024, 11:23:50 AM
    Author     : trios
--%>

<%@page import="Connection.Dbconnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       <%
            String Hospital_Id=request.getParameter("Hospital_Id");
            Dbconnection db1=new Dbconnection();
            String query="update organ_donation.hospital_reg set Sts='Rejected' where Hospital_Id='"+Hospital_Id+"'";
            int i=db1.update(query);
            if(i>0)
            {
                session.setAttribute("msg", "Rejected Sucessfully!!");
                response.sendRedirect("Hospital_Approve.jsp");
            }
        %>
    </body>
</html>
