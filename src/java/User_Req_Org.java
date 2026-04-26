import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Iterator;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.tomcat.util.http.fileupload.FileItem;
import org.apache.tomcat.util.http.fileupload.FileUploadException;
import org.apache.tomcat.util.http.fileupload.RequestContext;
import org.apache.tomcat.util.http.fileupload.disk.DiskFileItemFactory;
import org.apache.tomcat.util.http.fileupload.servlet.ServletFileUpload;
import org.apache.tomcat.util.http.fileupload.servlet.ServletRequestContext;

@WebServlet(urlPatterns = {"/User_Req_Org"})
public class User_Req_Org extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, FileUploadException, ClassNotFoundException, SQLException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        try {
            String User_Adhar="",User_Name = "" ,Blood="",Age = "", Gender = "",Mobile="",Hospital_Id="",Hospital_Name="" , User_Id="";
            StringBuilder organs = new StringBuilder();  

            DiskFileItemFactory factory = new DiskFileItemFactory();
            factory.setSizeThreshold(4012);

            ServletFileUpload upload = new ServletFileUpload(factory);

             List<FileItem> items = upload.parseRequest(new ServletRequestContext(request));
            
            Iterator iter = items.iterator();
            while (iter.hasNext()) {
                FileItem item = (FileItem) iter.next();
                if (item.isFormField()) {
                    String name = item.getFieldName();
                    String value = item.getString();

                    if (name.equalsIgnoreCase("User_Adhar")) {
                        User_Adhar = value;
                    } 
                    else if (name.equalsIgnoreCase("User_Name")) {
                        User_Name = value;
                    }
                    else if (name.equalsIgnoreCase("Blood")) {
                        Blood = value;
                    }  
                    else if (name.equalsIgnoreCase("Age")) {
                        Age = value;
                    }
                    else if (name.equalsIgnoreCase("Gender")) {
                        Gender = value;
                    }
                    else if (name.equalsIgnoreCase("Mobile")) {
                        Mobile = value;
                    }
                     else if (name.equalsIgnoreCase("Organ[]")) {
                        if (organs.length() > 0) {
                            organs.append(", ");
                        }
                        organs.append(value);
                        
                    }
                     else if (name.equalsIgnoreCase("Hospital_Id")) {
                        Hospital_Id = value;
                    }
                     else if (name.equalsIgnoreCase("Hospital_Name")) {
                        Hospital_Name = value;
                    }
                     else if (name.equalsIgnoreCase("User_Id")) {
                        User_Id = value;
                    }
                    
                } else {
                   
                }
            }

                
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/organ_donation", "root", "admin");
                    
                    String query = "INSERT INTO user_req_org VALUES (?,?,?,?,?,?,?,?,?,?,'No','No',?)";
                    PreparedStatement stInsert = con.prepareStatement(query);
                    stInsert.setInt(1, 0);
                    stInsert.setString(2, User_Adhar);                   
                    stInsert.setString(3, User_Name);               
                    stInsert.setString(4, Blood);                    
                    stInsert.setString(5, Age);
                    stInsert.setString(6, Gender);
                    stInsert.setString(7, Mobile);
                    stInsert.setString(8 , organs.toString());
                    stInsert.setString(9 , Hospital_Id);
                    stInsert.setString(10 , Hospital_Name);
                    stInsert.setString(11 , User_Id);
                                       
                    int result = stInsert.executeUpdate();

                  
                    if (result > 0) {
                        session.setAttribute("msg", "Rquest Successfully Sent.");
                        response.sendRedirect("User_Home.jsp"); // Redirect to login page
                    }
                
             else {
                session.setAttribute("msg", "Request Not Sent");
                response.sendRedirect("User_Req_Org.jsp");
            }
        
        } catch (Exception e) {
            out.println(e);
        } finally {
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (FileUploadException e) {
            Logger.getLogger(User_Req_Org.class.getName()).log(Level.SEVERE, null, e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "File upload failed.");
        } catch (ClassNotFoundException e) {
            Logger.getLogger(User_Req_Org.class.getName()).log(Level.SEVERE, null, e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database driver not found.");
        } catch (SQLException e) {
            Logger.getLogger(User_Req_Org.class.getName()).log(Level.SEVERE, null, e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database access error.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
