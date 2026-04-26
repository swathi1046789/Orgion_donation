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

@WebServlet(urlPatterns = {"/Add_Donate_Org"})
public class Add_Donate_Org extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, FileUploadException, ClassNotFoundException, SQLException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(true);

        try {
            String Donor_Adhar="",Donor_Name = "" ,Blood="",Age = "", Gender = "",Mobile="",Mail="",Address="";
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

                    if (name.equalsIgnoreCase("Donor_Adhar")) {
                        Donor_Adhar = value;
                    } 
                    else if (name.equalsIgnoreCase("Donor_Name")) {
                        Donor_Name = value;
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
                    else if (name.equalsIgnoreCase("Mail")) {
                        Mail = value;
                    }
                     else if (name.equalsIgnoreCase("Address")) {
                        Address = value;
                    }
                    else if (name.equalsIgnoreCase("Organ[]")) {
                        if (organs.length() > 0) {
                            organs.append(", ");
                        }
                        organs.append(value);
                        
                    }
                } else {
                   
                }
            }

                
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/organ_donation", "root", "admin");
                String query = "SELECT * FROM add_donate_org WHERE Donor_Adhar=?";
                PreparedStatement st = con.prepareStatement(query);
                st.setString(1, Donor_Adhar);

                ResultSet rsCheck = st.executeQuery();

                
        boolean organAlreadyAdded = false;
        while (rsCheck.next()) {
            String existingOrgans = rsCheck.getString("Organ");
            String[] existingOrganArray = existingOrgans.split(", ");
            String[] newOrganArray = organs.toString().split(", ");
            
            for (String newOrgan : newOrganArray) {
                for (String existingOrgan : existingOrganArray) {
                    if (newOrgan.equals(existingOrgan)) {
                        organAlreadyAdded = true;
                        break;
                    }
                }
                if (organAlreadyAdded) break;
            }
        }

        if (organAlreadyAdded) {
            session.setAttribute("msg", "Donor already added these organs. Please choose different organs.");
            response.sendRedirect("Add_Donate_Org.jsp");
        }
                else{
                
                
                
                    String query1 = "INSERT INTO add_donate_org VALUES (?,?,?,?,?,?,?,?,?,?,?,?)";
                    PreparedStatement stInsert = con.prepareStatement(query1);
                    stInsert.setInt(1, 0);
                    stInsert.setString(2, Donor_Adhar);                   
                    stInsert.setString(3, Donor_Name);               
                    stInsert.setString(4, Blood);                    
                    stInsert.setString(5, Age);
                    stInsert.setString(6, Gender);
                    stInsert.setString(7, Mobile);
                    stInsert.setString(8, Mail);
                    stInsert.setString(9, Address);
                    stInsert.setString(10, organs.toString());
                    
                    
                    java.util.Date now = new java.util.Date();
                    java.sql.Date Date = new java.sql.Date(now.getTime());
                    java.sql.Time Time = new java.sql.Time(now.getTime());
  
                    stInsert.setDate(11, Date);
                       stInsert.setTime(12, Time);
                   
                    
                                       
                    int result = stInsert.executeUpdate();

                  
                    if (result > 0) {
                        session.setAttribute("msg", "Organs Added Successfully.");
                        response.sendRedirect("Donor_Home.jsp"); // Redirect to login page
                   
        }
             else {
                session.setAttribute("msg", "Organs Not Added");
                response.sendRedirect("Add_Donate_Org.jsp");
                    }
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
            Logger.getLogger(Add_Donate_Org.class.getName()).log(Level.SEVERE, null, e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "File upload failed.");
        } catch (ClassNotFoundException e) {
            Logger.getLogger(Add_Donate_Org.class.getName()).log(Level.SEVERE, null, e);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database driver not found.");
        } catch (SQLException e) {
            Logger.getLogger(Add_Donate_Org.class.getName()).log(Level.SEVERE, null, e);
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
