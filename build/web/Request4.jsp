
<%@page import="Connection.Dbconnection"%>
<%-- 
    Document   : Request4
    Created on : 12 Sep, 2024, 11:52:17 AM
    Author     : trios
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            String Donor_Id=request.getParameter("D_Id");
            Dbconnection db1=new Dbconnection();
            String query="update organ_donation.donor_reg set Sts='Rejected' where D_Id='"+Donor_Id+"'";
            int i=db1.update(query);
            if(i>0)
            {
                session.setAttribute("msg", "Rejected Sucessfully!!");
                response.sendRedirect("Donor_Approve.jsp");
            }
        %>
    </body>
</html>
