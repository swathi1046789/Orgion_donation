<%-- 
    Document   : Get_Hospital_Id
    Created on : 13 Sep, 2024, 10:40:56 AM
    Author     : trios
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.Dbconnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String hospitalName = request.getParameter("hospitalName");

    if (hospitalName != null && !hospitalName.isEmpty()) {
        try {
            Dbconnection db = new Dbconnection();
            ResultSet rs = db.Select("SELECT H_Id FROM hospital_reg WHERE Hospital_Name = '" + hospitalName + "'");
            if (rs.next()) {
                out.print(rs.getString("H_Id"));
            } else {
                out.print("Not found");
            }
        } catch (Exception e) {
            out.print("Error: " + e.getMessage());
        }
    }
%>
