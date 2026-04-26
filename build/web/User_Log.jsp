<%-- 
    Document   : User_Log
    Created on : 12 Sep, 2024, 3:13:00 PM
    Author     : trios
--%>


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
<style>
      
        .container2 {
            display: none; /* Initially hide the second form */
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
            <li><a href="index.jsp">Home</a></li>
          
                
                   
            <li class="dropdown"><a  href="#"><span>Hospital</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
              <ul>
                <li><a href="Hospital_Reg.jsp">Register</a></li>
                <li><a href="Hospital_Log.jsp">login</a></li>              
              </ul>
            </li>
            
             <li class="dropdown"><a href="#"><span>Donor</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
              <ul>
                <li><a href="Donor_Reg.jsp">Register</a></li>
                <li><a href="Donor_Log.jsp">login</a></li>              
              </ul>
            </li>
            <li><a class="active" href="User_Log.jsp">User Login</a></li>
                <li><a href="Admin_Log.jsp">Admin Login</a></li>
              <li><a href="#about">About</a></li>
            <li><a href="#services">Services</a></li> 
       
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
              <h2>Transform  <span>Lives Through</span> Donation!</h2>
              
              <a href="#featured-services" class="btn-get-started">Get Started</a>
            </div>
          </div>
        </div>
      </div>

      <div id="hero-carousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="5000">

        <div class="carousel-item active">
          <img src="assets/img/hero-carousel//home.png" alt="">
        </div>


        

      </div>

    </section><!-- /Hero Section -->
    
    <script>
        function sendOTP(event) {
            event.preventDefault(); // Prevent the form from submitting normally

            var email = document.getElementById('email').value;

            var xhr = new XMLHttpRequest();
            xhr.open('POST', 'SendOTP', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            xhr.onload = function() {
                if (xhr.status === 200) {
                    // Hide the first form and show the second form
                    document.querySelector('.container1').style.display = 'none';
                    document.querySelector('.container2').style.display = 'block';
                } else {
                    alert('An error occurred while sending the OTP.');
                }
            };
            xhr.send('email=' + encodeURIComponent(email));
        }
    </script>
    
 <% String msg=(String)session.getAttribute("msg");
    if(msg!=null){
    %>
    <script> alert("<%=msg %>"); </script>
    <% } session.removeAttribute("msg");  %>
           
    
     
         
    
    
    
    <h2 class="header-title">User Login</h2>
            
    
    <div class="container1">
            <div class="formbold-main-wrapper">

  <div class="formbold-form-wrapper">
    
    <form  action="SendOTP" method="post" onsubmit="sendOTP(event)">
      <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label"> Email Id</label>
          <input type="text"  name="email"   id="email"  placeholder="Enter your Email Id" class="formbold-form-input" required />
        </div>
      </div>
  
      <button class="formbold-btn" >Send OTP</button>
    </form>
  </div>
</div>
    </div>
    
    
    <div class="container2">
            
            <div class="formbold-main-wrapper">

  <div class="formbold-form-wrapper">
    
    <form action="User_Log" method="post" >      
      <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label"> Email</label>
          <input type="text"  name="email" id="email" placeholder="Enter your Email" class="formbold-form-input" required />
        </div>

        
      </div>
        
        <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label">OTP </label>
          <input type="text" name="otp"  id="otp"  placeholder="Enter your OTP" class="formbold-form-input" required />
        </div>

      </div>
        
        <div class="formbold-mb-3">
        <div>
          <label for="firstname" class="formbold-form-label">Password </label>
          <input type="text" name="password"  id="password" placeholder="Enter your Password" class="formbold-form-input" required />
        </div>

        
      </div>

     
     
      
      <button class="formbold-btn" >Login Now</button>
    </form>
  </div>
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

