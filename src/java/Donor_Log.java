
import Connection.Dbconnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(urlPatterns = {"/Donor_Log"})
public class Donor_Log extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session=request.getSession(true);
   try {
               Dbconnection connection=new Dbconnection();
            String Donor_Adhar=request.getParameter("Donor_Adhar");
            String Password=request.getParameter("Password");
           String query="Select * from donor_reg where Donor_Adhar='"+Donor_Adhar+"' and Password='"+Password+"'";
            ResultSet rs=connection.Select(query);
            if(rs.next())
                
          { 
              String st=rs.getString("sts");
              if(st.equals("Rejected"))
              {
                  session.setAttribute("msg","YOUR ACCOUNT REJECTED!");
                  response.sendRedirect("Donor_Log.jsp");
              }
               if(st.equals("NO"))
              {
                  session.setAttribute("msg","Approval Is Must!");
                  response.sendRedirect("Donor_Log.jsp");
              }
              else
            {
               int id=rs.getInt("D_Id");   
                session.setAttribute("D_Id",id);
                session.setAttribute("msg","Successfully Login");               
                   session.setAttribute("Donor_Adhar",Donor_Adhar);
                     session.setAttribute("Password",Password);
                 
                response.sendRedirect("Donor_Home.jsp");
            }
          }
             else
            {
               
                
               session.setAttribute("msg","Invalid user name and password");
                response.sendRedirect("Donor_Log.jsp");
                
                
            }
        }
       catch(Exception ex)
        {
            out.println(ex);
        } 
        finally {            
            out.close();
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP
     * <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP
     * <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>
}