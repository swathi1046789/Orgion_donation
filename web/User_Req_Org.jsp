<%-- 
    Document   : User_Req_Org
    Created on : 12 Sep, 2024, 3:34:22 PM
    Author     : trios
--%>


<%-- 
    Document   : User_Home
    Created on : 12 Sep, 2024, 3:23:32 PM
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
   <link href="assets/css/form.css" rel="stylesheet">

</head>
 <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script>
            function fetchHospitalId() {
                var hospitalName = document.getElementById("hospitalNameSelect").value;

                $.ajax({
                    type: "GET",
                    url: "Get_Hospital_Id.jsp", // Call the new JSP file
                    data: { hospitalName: hospitalName },
                    success: function(response) {
                        document.getElementById("hospitalIdField").value = response.trim(); // Update hospitalIdField
                    },
                    error: function(xhr, status, error) {
                        console.error("Error fetching hospital ID: " + error);
                    }
                });
            }
        </script>
<body class="index-page">

  <header id="header" class="header sticky-top">

   

    <div class="branding d-flex align-items-cente">

      <div class="container position-relative d-flex align-items-center justify-content-between">
        <a href="index.jsp" class="logo d-flex align-items-center">
         
          <h1 class="sitename">Organ Donation</h1>
        </a>

        <nav id="navmenu" class="navmenu">
          <ul>
            <li><a href="User_Home.jsp" >Home</a></li>
                   
               <li><a class="active" href="User_Req_Org.jsp">Request Organ</a></li>
                <li><a href="View_Near_Hosp.jsp">Near By Hospital </a></li>
                <li><a href="View_User_Req.jsp">Your Request</a></li>
                <li><a href="index.jsp">Log Out</a></li>
       
          </ul>
          <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
        </nav>

      </div>

    </div>

  </header>

  <main class="main">

    <!-- Hero Section -->
    <section id="hero" class="hero section light-background">

      <div class="info d-flex align-items-center">
        <div class="container">
          <div class="row justify-content-center" data-aos="fade-up" data-aos-delay="100">
            <div class="col-lg-8 text-center">
              <h2>Welcome  <span>To USER </span> Home!</h2>
            
              <a href="#featured-services" class="btn-get-started">Get Started</a>
            </div>
          </div>
        </div>
      </div>

      <div id="hero-carousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="5000">

        <div class="carousel-item active">
          <img src="assets/img/hero-carousel/uhome.jpg" alt="">
        </div>


        

      </div>

    </section><!-- /Hero Section -->

   
       
          
         <%
        Integer id = (Integer) session.getAttribute("AU_Id");
        String name = (String) session.getAttribute("Email");

        if (id != null && name != null) {
            try {
                Dbconnection db = new Dbconnection();
                ResultSet rs = db.Select("SELECT * FROM add_user WHERE AU_Id='" + id + "' AND Mail='" + name + "'");
                if (rs.next()) {
                    String userName = rs.getString("User_Name");
    %>
    
       <h2 class="header-title"> Request Organ</h2>
    
     <div class="formbold-main-wrapper">
            <div class="formbold-form-wrapper">
                <form action="User_Req_Org" enctype="multipart/form-data" method="post">    
                    <div class="formbold-mb-3">
                        <div>
                            
                            <label for="firstname" class="formbold-form-label"> User Name</label>
                            <input type="text"  name="User_Name" value="<%=rs.getString("User_Name")%>" readonly class="formbold-form-input" />
                        </div>
                    </div>
                    
                     <div class="formbold-mb-3">
                        <div>
                            <label for="firstname" class="formbold-form-label"> User Blood Group</label>
                            <input type="text"  name="Blood" value="<%=rs.getString("Blood")%>" readonly class="formbold-form-input" />
                        </div>
                    </div>
                    
                    <div class="formbold-input-flex">
                        <div>
                            <label for="firstname" class="formbold-form-label">Age</label>
                            <input type="text"  name="Age" value="<%=rs.getString("Age")%>" readonly class="formbold-form-input" />
                        </div>
                  
                 
                        <div>
                            <label for="firstname" class="formbold-form-label"> Gender</label>
                            <input type="text"  name="Gender" value="<%=rs.getString("gender")%>" readonly class="formbold-form-input"  />
                        </div>
                    </div>
                    
                     <div class="formbold-mb-3">
                        <div>
                            <label for="firstname" class="formbold-form-label"> Mobile</label>
                            <input type="text"   name="Mobile" value="<%=rs.getString("Mobile")%>" readonly class="formbold-form-input"  />
                        </div>
                    </div>
                    
                    <div class="formbold-mb-3">
                        <div>
                            <label for="firstname" class="formbold-form-label"> Organ Name</label>
                            <input  type="checkbox" name="Organ[]" value="Heart"> Heart<br>
                        <input type="checkbox" name="Organ[]" value="Liver"> Liver<br>
                        <input type="checkbox" name="Organ[]" value="Kidneys"> Kidneys<br>
                          <input type="checkbox" name="Organ[]" value="Pancreas"> Pancreas<br>
                          <input type="checkbox" name="Organ[]" value="Intestines"> Intestines<br><br>
                            
                        </div>
                    </div>
                    
                          <div class="formbold-mb-3">
                        

                        <div>
                          
                            <input type="hidden" name="Hospital_Id"  id="hospitalIdField"   placeholder="Capacity" class="formbold-form-input" required />
                        </div>
                    </div>

                    <div class="formbold-mb-3">
                        <div>
                            <label for="firstname" class="formbold-form-label">Choose Hospital  </label>
                            <select class="formbold-form-input" name="Hospital_Name" id="hospitalNameSelect" onchange="fetchHospitalId()">
                                
                          
                            <option Value="Select Hospital">Select Hospital </option>
            <%
                    ResultSet ts=db.Select("Select * From hospital_reg");                   
                    while(ts.next()){
            
            %>
                
                <option value="<%=ts.getString("Hospital_Name")%>"><%=ts.getString("Hospital_Name")%>   </option>
           
            
              <%
                    }
              %>
                </select>
                        </div>
                    </div>

                   <input type="HIDDEN" name="User_Adhar" value="<%=rs.getString("User_Adhar")%>" readonly>
                   <input type="HIDDEN" name="User_Id" value="<%=rs.getString("AU_Id")%>" readonly>
               
                    <button class="formbold-btn" >Request</button>
                </form>
            </div>
        </div>
      
    
    
    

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