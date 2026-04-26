<%-- 
    Document   : newjspRequest5
    Created on : 13 Sep, 2024, 2:30:50 PM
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
            String User_Request_Id=request.getParameter("UR_Id");
            Dbconnection db1=new Dbconnection();
            String query="update organ_donation.user_req_org set Hospital_Sts='Approved' where UR_Id='"+User_Request_Id+"'";
            int i=db1.update(query);
            if(i>0)
            {
                session.setAttribute("msg", "Approved Sucessfully!!");
                response.sendRedirect("Hospital_View_User_Req.jsp");
            }
        %>
    </body>
</html>
