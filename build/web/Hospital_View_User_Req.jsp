<%-- 
    Document   : Hospital_View_User_Req
    Created on : 13 Sep, 2024, 12:05:46 PM
    Author     : trios
--%>

<%-- 
    Document   : Add_User
    Created on : 12 Sep, 2024, 12:42:04 PM
    Author     : trios
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.Dbconnection"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <title>Organ Donation</title>
  <meta name="description" content="">
  <meta name="keywords" content="">

  <!-- Favicons -->
  <link href="assets/img/favicon.png" rel="icon">
  <link href="assets/img/apple-touch-icon.png" rel="apple-touch-icon">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com" rel="preconnect">
  <link href="https://fonts.gstatic.com" rel="preconnect" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&family=Montserrat:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet">

  <!-- Vendor CSS Files -->
  <link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
  <link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">
  <link href="assets/vendor/aos/aos.css" rel="stylesheet">
  <link href="assets/vendor/swiper/swiper-bundle.min.css" rel="stylesheet">
  <link href="assets/vendor/glightbox/css/glightbox.min.css" rel="stylesheet">

  <!-- Main CSS File -->
  <link href="assets/css/main.css" rel="stylesheet">
  <link href="assets/css/view.css" rel="stylesheet">

</head>

<body class="index-page">

  <header id="header" class="header sticky-top">

   

    <div class="branding d-flex align-items-cente">

      <div class="container position-relative d-flex align-items-center justify-content-between">
        <a href="index.jsp" class="logo d-flex align-items-center">
         
          <h1 class="sitename">Organ Donation</h1>
        </a>

        <nav id="navmenu" class="navmenu">
          <ul>
            <li><a href="Hospital_Home.jsp">Home</a></li>
          
         
                <li><a  href="Add_User.jsp">Add Users</a></li>
                <li><a  class="active" href="Hospital_View_User_Req.jsp">User Request</a></li>
                <li><a href="Match_Donor.jsp">Matching Donor</a></li>
                <li><a href="index.jsp">Log Out</a></li>
       
          </ul>
          <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
        </nav>

      </div>

    </div>

  </header>

    <%
        Integer id = (Integer) session.getAttribute("H_Id");
        String Password = (String) session.getAttribute("Password");

        if (id != null && Password != null) {
            try {
                Dbconnection db = new Dbconnection();
                ResultSet userResult = db.Select("SELECT * FROM hospital_reg WHERE H_Id='" + id + "' AND Password='" + Password + "'");
                if (userResult.next()) {
                    String userName = userResult.getString("Hospital_Name");
    %>
  <main class="main">

    <!-- Hero Section -->
    <section id="hero" class="hero section light-background">

      <div class="info d-flex align-items-center">
        <div class="container">
          <div class="row justify-content-center" data-aos="fade-up" data-aos-delay="100">
            <div class="col-lg-8 text-center">
              <h2>Welcome  <span><%=userName%></span> Hospital!</h2>
              
              <a href="#featured-services" class="btn-get-started">Get Started</a>
            </div>
          </div>
        </div>
      </div>

      <div id="hero-carousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="5000">

        <div class="carousel-item active">
          <img src="assets/img/hero-carousel/hospital.jpg" alt="">
        </div>


        

      </div>

    </section><!-- /Hero Section -->

        <% String msg=(String)session.getAttribute("msg");
    if(msg!=null){
    %>
    <script> alert("<%=msg %>"); </script>
    <% } session.removeAttribute("msg");  %>
    
          

  <h2 class="header-title"> User Request</h2>
        <%
           Dbconnection dbc=new Dbconnection();
           ResultSet rs=dbc.Select("Select * from user_req_org where Admin_Sts='Approved' and Hospital_Sts='No' and Hospital_Id='"+id+"'");
           while (rs.next()) {
               
          
        %>
        
         <div class="card1">
            <div class="card1-image">
                <img src="User_Img.jsp?name=<%=rs.getInt("User_Id")%>" class="card-img-top" alt="Profile Picture" width="200px" height="250px">
            </div>
          <div class="card1-content">                
                        <p class="card-text">
                            <strong>USER NAME: </strong> <%= rs.getString("User_Name")%><br>
                            <strong>BLOOD GROUP: </strong> <%= rs.getString("Blood")%><br>
                            <strong>AGE: </strong> <%= rs.getString("Age")%><br>
                            <strong>GENDER: </strong><%= rs.getString("Gender")%><br>    
                            <strong>REQUESTED ORGAN: </strong><%= rs.getString("Organ")%><br>                           
                            <strong>HOSPITAL NAME: </strong><%= rs.getString("Hospital_Name")%><br> 
                            <strong>ADMIN STATUS: </strong><%= rs.getString("Admin_Sts")%><br> 
                            <strong>HOSPITAL STATUS: </strong><%= rs.getString("Hospital_Sts")%><br> 
                           
                        </p> 
                        <a href="Request5.jsp?UR_Id=<%= rs.getString("UR_Id") %>" class="btn btn-success">Approved</a>
                        <a href="Request6.jsp?UR_Id=<%= rs.getString("UR_Id") %>"  class="btn btn-danger">Rejected</a>
                    </div> 
                </div>

                            
             
           
            <%
                }
            %>
 
        
    

  </main>

  <footer id="footer" class="footer dark-background">
    <div class="container">
      <h3 class="sitename">Organ Donation</h3>
      <p>For inquiries, support, or more information, feel free to contact us anytime.</p>
      <div class="social-links d-flex justify-content-center">
        <a href=""><i class="bi bi-twitter-x"></i></a>
        <a href=""><i class="bi bi-facebook"></i></a>
        <a href=""><i class="bi bi-instagram"></i></a>
        <a href=""><i class="bi bi-skype"></i></a>
        <a href=""><i class="bi bi-linkedin"></i></a>
      </div>
     
    </div>
  </footer>
    
     <% 
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        } else {
            session.setAttribute("msg", "Session Out Please Login");
            response.sendRedirect("error.jsp");
        }
    %>


  <!-- Scroll Top -->
  <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

  <!-- Preloader -->
  <div id="preloader"></div>

  <!-- Vendor JS Files -->
  <script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
  <script src="assets/vendor/php-email-form/validate.js"></script>
  <script src="assets/vendor/aos/aos.js"></script>
  <script src="assets/vendor/swiper/swiper-bundle.min.js"></script>
  <script src="assets/vendor/glightbox/js/glightbox.min.js"></script>
  <script src="assets/vendor/imagesloaded/imagesloaded.pkgd.min.js"></script>
  <script src="assets/vendor/isotope-layout/isotope.pkgd.min.js"></script>

  <!-- Main JS File -->
  <script src="assets/js/main.js"></script>

</body>

</html>


