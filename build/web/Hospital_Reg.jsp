<%-- 
    Document   : Hospital_Reg
    Created on : 11 Sep, 2024, 4:39:39 PM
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
        <script src="https://api.tomtom.com/maps-sdk-for-web/cdn/5.x/5.64.0/services/services-web.min.js"></script>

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
                            <li><a href="index.jsp" >Home</a></li>



                            <li class="dropdown"><a class="active"  href="#"><span>Hospital</span> <i class="bi bi-chevron-down toggle-dropdown"></i></a>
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
                            <li><a  href="User_Log.jsp">User Login</a></li>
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
            <% String msg = (String) session.getAttribute("msg");
                if (msg != null) {
            %>
            <script> alert("<%=msg%>");</script>
            <% }
        session.removeAttribute("msg");%>
            <script type="text/javascript">
                var map = null;
                var latLong = null;
                function showlocation() {
                    // One-shot position request.
                    navigator.geolocation.getCurrentPosition(callback);
                }

                function callback(position) {

                    var lat = position.coords.latitude;
                    var lon = position.coords.longitude;
                    document.getElementById("lat").value = lat;
                    document.getElementById("lan").value = lon;

                    latLong = new google.maps.LatLng(lat, lon);

                    var latlng = new google.maps.LatLng(lat, lon);
                    var geocoder = new google.maps.Geocoder();
                    geocoder.geocode
                            ({'latLng': latlng},
                                    function (results, status)
                                    {
                                        var add = document.getElementById("loc1").value = results[0].formatted_address;
                                        alert(add);
                                    });
                    var addr = document.getElementById("loc1").value;
                    if (addr === '' || addr === null || addr === undefined) {
                        tt.services.reverseGeocode({key: "1MmbJI1SBWF7Yht63JQXbpE5Yp5BvAge", position: latLong})

                                .go()
                                .then(function (results) {
                                    // alert("success");
                                    var add = document.getElementById("loc1").value = results.addresses[0].address.freeformAddress;
                                    //alert(add); 
                                    //alert(results.addresses[0].address.freeformAddress);
                                });
                        initMap();
                    }
                }
                function initMap() {
                    var mapOptions = {
                        center: latLong,
                        zoom: 8,
                        mapTypeId: google.maps.MapTypeId.ROADMAP
                    };
                    map = new google.maps.Map(document.getElementById("map-canvas"),
                            mapOptions);
                    var marker = new google.maps.Marker({
                        position: latLong
                    });

                    marker.setMap(map);
                    map.setZoom(8);
                    map.setCenter(marker.getPosition());
                }

                //   google.maps.event.addDomListener(window, 'load', initMap);
            </script>

            <h2 class="header-title">Hospital register</h2>
            <div class="formbold-main-wrapper">

                <div class="formbold-form-wrapper">

                    <form action="Hospital_Reg" enctype="multipart/form-data" method="post">   
                        <div class="formbold-mb-3">
                            <div>
                                <label for="firstname" class="formbold-form-label"> Hospital Name </label>
                                <input type="text"  name="Hospital_Name"  id="firstname" placeholder="Enter Hospital name" class="formbold-form-input" required />
                            </div>


                        </div>
                        <div class="formbold-mb-3">
                            <div>
                                <label for="firstname" class="formbold-form-label">Hospital Id </label>
                                <input type="text" name="Hospital_Id"  id="firstname" placeholder="Hospital Id" class="formbold-form-input" required />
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


                        <div class="formbold-mb-3">
                            <div>
                                <label for="firstname" class="formbold-form-label"> Year Of Start </label>
                                <input type="number"   name="Year"   id="firstname" placeholder="Year" class="formbold-form-input"  required/>
                            </div>
                        </div>


                        <div class="formbold-mb-3">
                            <div>
                                <label for="firstname" class="formbold-form-label"> State </label>
                                <input type="text"   name="State"   id="firstname" placeholder="State" class="formbold-form-input"  required/>
                            </div>
                        </div>
                        <input type="hidden" name="lat" id="lat"   hidden />
                        <input type="hidden" name="long" id="lan" hidden />

                        <div class="formbold-mb-3">
                            <div>
                                <label for="firstname" class="formbold-form-label">City </label>
                                <input type="text"  name="City"  id="firstname" placeholder="City" class="formbold-form-input"  required />
                            </div>
                        </div>

                        <div class="formbold-mb-3">
                            <div>
                                <label for="firstname" class="formbold-form-label"> Address</label>
                                <input type="text" value="" name="address" id="loc1"  placeholder="Enter your name" class="formbold-form-input" required />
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



            <script  src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBOU-GKNx-YL5o-b8cvlqgyn0rso6iQtUk&callback=showlocation"
            type="text/javascript"></script>

         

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

