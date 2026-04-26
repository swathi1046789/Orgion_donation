<%-- 
    Document   : Match_Donor
    Created on : 16 Sep, 2024, 10:20:52 AM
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

</head>
<style>
#match {
  font-family: Arial, Helvetica, sans-serif;
  border-collapse: collapse;
  width: 100%;
  text-align: center;
}

#match td, #match th {
  border: 1px solid #ddd;
  padding: 8px;
  text-align: center;
}

#match tr:nth-child(even){background-color: #f2f2f2;}

#match tr:hover {background-color: #ddd;}

#match th {
  padding-top: 12px;
  padding-bottom: 12px;
  text-align: center;
  background-color: blueviolet;
  color: white;
}
.header-title {
            text-align: center;
            font-size: 2rem;
            font-weight: bold;
            color: #740058;

            text-transform: uppercase;
            background-color: #dd9fd1;
            padding: 10px;

            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            margin-bottom: 0px;
        }
</style>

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
          
         
                <li><a   href="Add_User.jsp">Add Users</a></li>
                <li><a href="Hospital_View_User_Req.jsp">User Request</a></li>
                <li><a class="active" href="Match_Donor.jsp">Matching Donor</a></li>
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

       
          

    <h2 class="header-title">Matched Donors</h2>
    <%
       // Fetch user requests for organs from this hospital
       ResultSet rs = db.Select("SELECT * FROM user_req_org WHERE Hospital_Id='" + id + "'");
       
    %>
    <table id="match">
        <tr>
            <th>Patient Name</th>
            <th>Patient Mobile</th>
            <th>Requested Organ</th>
            <th>Donor Name</th>
            <th>Donor Mobile</th>
            <th>Matched Organ</th>
        </tr>
    
    <%       
       while(rs.next()){ 
           String username = rs.getString("User_Name");
           String requestedOrgans = rs.getString("Organ"); // Multiple organs separated by commas
           String patientMobile = rs.getString("Mobile");
           String[] requestedOrganArray = requestedOrgans.split(",\\s*");
                      
           ResultSet ts = db.Select("SELECT * FROM add_donate_org");
           boolean donorFound = false;
                      
           while(ts.next()){ 
               String donorname = ts.getString("Donor_Name");
               String donorMobile = ts.getString("Mobile");
               String donorOrgans = ts.getString("Organ");  // Donor has multiple organs
               boolean organMatched = false;
               
               // Check if the donor has any of the requested organs
               for (String requestedOrgan : requestedOrganArray) {
                   if (donorOrgans.contains(requestedOrgan)) {
                       organMatched = true;
                       break;
                   }
               }

               if (organMatched) {
    %>
            <tr>
                <td><%= username %></td>                
                <td><%= patientMobile %></td>               
                <td><%= requestedOrgans %></td>
                <td><%= donorname %></td>
                <td><%= donorMobile %></td>
                <td><%= requestedOrgans %></td> <!-- Show all requested organs -->
            </tr>
    <%
                   donorFound = true;
               }
           }
           
           // If no donor was found for the requested organ
           if (!donorFound) {
    %>
            <tr>
                <td><%= username %></td>                
                <td><%= patientMobile %></td>               
                <td><%= requestedOrgans %></td>
                <td colspan="3">No matching donors found</td>
            </tr>
    <%
           }
       }
    %>
    </table>

    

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

