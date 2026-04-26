<%-- 
    Document   : View_Near_Hosp
    Created on : 16 Sep, 2024, 4:14:23 PM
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

  
  <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
  <link rel="stylesheet" href="https://api.mapbox.com/mapbox-gl-js/v2.7.0/mapbox-gl.css">
        
        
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
    <link href="assets/css/view.css" rel="stylesheet">

  <!-- Main CSS File -->
  <link href="assets/css/main.css" rel="stylesheet">
       <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
        <script src="https://api.mapbox.com/mapbox-gl-js/v2.7.0/mapbox-gl.js"></script>
        <script src="https://api.mapbox.com/mapbox-gl-js/plugins/mapbox-gl-directions/v5.0.1/mapbox-gl-directions.min.js"></script>
</head>

        <script>
           document.addEventListener('DOMContentLoaded', function() {
    mapboxgl.accessToken = 'YOUR_MAPBOX_ACCESS_TOKEN'; // Replace with your Mapbox Access Token

    function initMap(lat, lon) {
        var map = L.map('map').setView([lat, lon], 13);

        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            maxZoom: 18,
            attribution: 'Map data &copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
        }).addTo(map);

        L.marker([lat, lon]).addTo(map)
            .bindPopup("You are here")
            .openPopup();

        fetchNearbyHospitals(lat, lon, map);
    }

    function fetchNearbyHospitals(lat, lon, map) {
        var radius = 2000; // Search radius in meters (2 km)
        var query = '[out:json];' +
                    '(' +
                    'node["amenity"="hospital"](around:' + radius + ', ' + lat + ', ' + lon + ');' +
                    ');' +
                    'out;';
        
        fetch('https://overpass-api.de/api/interpreter?data=' + encodeURIComponent(query))
            .then(function(response) {
                return response.json();
            })
            .then(function(data) {
                var nearestHospital = null;
                var minDistance = Infinity;
                
                data.elements.forEach(function(element) {
                    var hospitalLat = element.lat;
                    var hospitalLon = element.lon;
                    var distance = getDistance(lat, lon, hospitalLat, hospitalLon);
                    
                    if (distance < minDistance) {
                        minDistance = distance;
                        nearestHospital = { lat: hospitalLat, lon: hospitalLon, name: element.tags.name || "Hospital" };
                    }

                    L.marker([element.lat, element.lon]).addTo(map)
                        .bindPopup(element.tags.name || "Hospital");
                });

                if (nearestHospital) {
                    L.marker([nearestHospital.lat, nearestHospital.lon]).addTo(map)
                        .bindPopup('Nearest Hospital: ' + nearestHospital.name)
                        .openPopup();
                    getRoute(lat, lon, nearestHospital.lat, nearestHospital.lon, map);
                }
            })
            .catch(function(error) {
                console.error('Error fetching hospital data:', error);
            });
    }

    function getDistance(lat1, lon1, lat2, lon2) {
        var R = 6371; // Radius of the earth in km
        var dLat = (lat2 - lat1) * Math.PI / 180;
        var dLon = (lon2 - lon1) * Math.PI / 180;
        var a = 
            0.5 - Math.cos(dLat)/2 +
            Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) * 
            (1 - Math.cos(dLon)) / 2;

        return R * 2 * Math.asin(Math.sqrt(a)) * 1000; // Distance in meters
    }

    function getRoute(startLat, startLon, endLat, endLon, map) {
        var directions = new mapboxgl.Directions({
            accessToken: mapboxgl.accessToken,
            unit: 'metric',
            profile: 'mapbox/driving',
            controls: {
                inputs: false,
                instructions: true
            }
        });

        map.addControl(directions, 'top-left');
        directions.setOrigin([startLon, startLat]);
        directions.setDestination([endLon, endLat]);
    }

    function getUserLocation() {
        navigator.geolocation.getCurrentPosition(function(position) {
            var lat = position.coords.latitude;
            var lon = position.coords.longitude;
            initMap(lat, lon);
        }, function(error) {
            console.error('Error getting location:', error.message);
            alert('Unable to retrieve your location. Please check your browser settings.');
        });
    }

    getUserLocation();
});

        </script>
        
        <style>
            #map {
                height: 600px;
                width: 90%;
                margin-left: 70px;
                border: 2px solid blue;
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
            <li><a href="User_Home.jsp" >Home</a></li>
                   
               <li><a href="User_Req_Org.jsp">Request Organ</a></li>
                <li><a class="active" href="View_Near_Hosp.jsp">Near By Hospital </a></li>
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
                ResultSet userResult = db.Select("SELECT * FROM add_user WHERE AU_Id='" + id + "' AND Mail='" + name + "'");
                if (userResult.next()) {
                    String userName = userResult.getString("User_Name");
    %>
    
      <h2 class="header-title"> Near By Hospitals</h2>
      <div id="map"></div>
    
    
   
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


