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
   <link href="assets/css/form.css" rel="stylesheet">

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
          
         
                <li><a  class="active" href="Add_User.jsp">Add Users</a></li>
                <li><a href="Hospital_View_User_Req.jsp">User Request</a></li>
                <li><a href="Match_Donor.jsp"> Matching Donor</a></li>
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
                ResultSet rs = db.Select("SELECT * FROM hospital_reg WHERE H_Id='" + id + "' AND Password='" + Password + "'");
                if (rs.next()) {
                    String userName = rs.getString("Hospital_Name");
    %>

  <main class="main">

    <!-- Hero Section -->
    <section id="hero" class="hero section light-background">

      <div class="info d-flex align-items-center">
        <div class="container">
          <div class="row justify-content-center" data-aos="fade-up" data-aos-delay="100">
            <div class="col-lg-8 text-center">
               <h2>Welcome  <span><%=userName%></span> Hospital!</h2>
              <p>Join us in the mission to save lives through organ donation. Our platform connects donors and recipients, making the process simple and secure. Together, we can give the gift of life and bring hope to those in need.</p>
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

       
  
   
            
    <h2 class="header-title">Add User</h2>
    <div class="formbold-main-wrapper">

  <div class="formbold-form-wrapper">
    
       <form action="Add_User" enctype="multipart/form-data" method="post">   
      <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label"> User Aadhar </label>
          <input type="text"  name="User_Adhar"  id="firstname" placeholder="Enter Aadhar number" class="formbold-form-input" required />
        </div>
             
          <input type="hidden" name="Hospital_Name" value="<%=userName%>" >
          <input type="hidden" name="H_Id" value="<%=id%>">
        
      </div>
        <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label">User Name </label>
          <input type="text" name="User_Name"  id="firstname" placeholder="User Name" class="formbold-form-input" required />
        </div>

        
      </div>
        
         <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label">Mail Id </label>
          <input type="text" name="Mail"  id="firstname" placeholder="Enter your Email" class="formbold-form-input" required />
        </div>

        
      </div>

      <div class="formbold-input-flex">
        <div>
            <label for="email" class="formbold-form-label"> Mobile Number </label>
            <input  type="number"   name="Mobile" id="email"  placeholder="Mobile Number"  class="formbold-form-input" required />
        </div>

        <div>
            <label class="formbold-form-label">Password</label>

            <input  type="password"   name="Password" id="email"  placeholder="Password"  class="formbold-form-input" required />
        </div>
      </div>
           
            <div class="formbold-input-flex">
        <div>
            <label for="email" class="formbold-form-label"> Blood Group </label>
            <input  type="text"   name="Blood" id="email"  placeholder="Blood Group"  class="formbold-form-input" required />
        </div>

        <div>
            <label class="formbold-form-label">Age</label>

            <input  type="number"   name="Age" id="email"  placeholder="Age"  class="formbold-form-input" required />
        </div>
      </div>
        
        
<div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label"> Gender </label>
           <select class="formbold-form-input" name="gender" id="occupation">
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Others">Others</option>
            </select>
        </div>
          </div>

    
    <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label"> State </label>
          <input type="text"   name="State"   id="firstname" placeholder="State" class="formbold-form-input"  required/>
        </div>
          </div>
                   
        <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label">City </label>
          <input type="text"  name="City"  id="firstname" placeholder="City" class="formbold-form-input"  required />
        </div>
              </div>
                    
                    <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label"> Address</label>
          <input type="text" value="" name="Address" id="loc1"  placeholder="Address" class="formbold-form-input" required />
        </div>
      </div>
     
                     <div class="formbold-form-file-flex">
        <label for="upload" class="formbold-form-label">
          Upload Image
        </label>
        <input type="file" name="Image"  id="upload"  class="formbold-form-file"
        />
      </div>
      
      <button class="formbold-btn"  >Register Now</button>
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
