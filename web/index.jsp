<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Movie Ticket Booking</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Arial', sans-serif;
    }

    body {
      background-color: #f4f4f4;
      color: #333;
      line-height: 1.6;
    }

    .navbar {
      background-color: white;
      padding: 15px 0;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .navbar ul {
      list-style: none;
      display: flex;
      justify-content: center;
      gap: 30px;
    }

    .navbar a {
      color: black;
      font-family: "Trebuchet MS";
      text-decoration: none;
      font-size: 1em;
      font-weight: 700;
      transition: color 0.3s;
    }

    .navbar a:hover {
      color: #e0e0e0;
    }

    .login-container {
      background-color: #000;
      padding: 20px;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 60px;
    }

    .compact-login-form {
      display: flex;
      max-width: 600px;
      width: 100%;
      gap: 10px;
    }

    .form-group {
      flex: 1;
    }

    .compact-login-form input {
      width: 100%;
      padding: 10px 15px;
      background: #222;
      border: 1px solid #333;
      color: #fff;
      border-radius: 4px;
      height: 40px;
      box-sizing: border-box;
    }

    .compact-login-form input::placeholder {
      color: #aaa;
    }

    .compact-login-form input:focus {
      outline: none;
      border-color: #555;
    }

    .compact-login-form button {
      background: #fff;
      color: #000;
      border: none;
      padding: 0 25px;
      border-radius: 4px;
      cursor: pointer;
      font-weight: 600;
      height: 40px;
      transition: background 0.2s;
    }

    .compact-login-form button:hover {
      background: #ddd;
    }

    .error {
      color: #ff4444;
      margin-right: 15px;
      font-size: 14px;
    }
  </style>
</head>
<body>
<div class="navbar">
  <ul>
    <li><a href="${pageContext.request.contextPath}/booking">Browse Movies</a></li>
    <li><a href="${pageContext.request.contextPath}/user/upcomingMovies">Upcoming Movies</a></li>
    <li><a href="${pageContext.request.contextPath}/user/news">News</a></li>
    <li><a href="${pageContext.request.contextPath}/user/feedback">Feedback</a></li>
    <li><a href="${pageContext.request.contextPath}/user/offers">Offers</a></li>
  </ul>
</div>



<div class="home_hero_wrapper">
  <!-- Background Video -->
  <div class="video_background">
    <video autoplay muted loop playsinline>
      <source src="${pageContext.request.contextPath}/Homeimages/homeback2.mp4" type="video/mp4">
      Your browser does not support the video tag.
    </video>
  </div>

  <!-- Content Over Video -->
  <div class="home_hero_content">
    <p class="hero_topic">CineBook – Your Gateway to the Big Screen</p>
    <p class="hero_para">Your one-stop destination for booking movie tickets online. Browse the latest blockbusters,
      check real-time showtimes, and reserve your seats instantly—all from the comfort of your home. Enjoy a
      smooth and secure ticketing experience with instant confirmation. Sit back, relax, and let the movie magic
      begin!
    </p>

    <p class="hero_para_two">Book Your Seat, Catch the Magic</p>

    <div class="animated_button">
      <div>
        <button class="btn"><i class="animation"></i>Book Now<i class="animation"></i></button>
      </div>
    </div>
  </div>
</div>


<p class="before_topic">Every great film begins with a story worth sharing</p>
<p class="about_topic">About Website Name – Your Gateway to the World of Cinema</p>
<p class="about_para">At MovieVerse, we celebrate the magic of movies. From the latest releases to fan favorites, we
  bring film lovers closer to the stories they love.
</p>


<hr class="horizontal_line">


<div class="full_about_cont">
  <div class="number1">
    <div class="number1_number1">
      <p class="number1_para">"Bringing unforgettable stories to life, one powerful frame at a time —
        capturing the emotion, drama, and magic that define great cinema."</p>
    </div>
    <div class="number1_number2">
      <p class="number1_para2">100%<br>Highest Quality</p>
    </div>
  </div>
  <div class="number2">
    <div class="number2_number1">
      <p class="number1_mid_para">At MovieVerse, we offer top-notch services including the latest movie news,
        honest reviews, trending trailers, and personalized recommendations. Whether you're a casual viewer
        or a film buff, we’ve got everything to enhance your movie experience.</p>
    </div>
  </div>
  <div class="number3">
    <div class="number3_number1">
      <p class="number1_para2">50K +<br> Possitve Riviews</p>
    </div>
    <div class="number3_number2">
      <p class="number3_para">"Dive into the world of cinema with us — where every scene, story, and
        soundtrack brings movie magic to life."</p>
    </div>
  </div>
</div>

<div class="third_content">
  <div class="video_cont">
    <div class="video-background">
      <video autoplay loop muted>
        <source src="${pageContext.request.contextPath}/Homeimages/secondvideo.mp4" type="video/mp4">
        Your browser does not support the video tag.
      </video>
    </div>
  </div>

  <div class="about_life">
    <div class="details_cont">
      <p class="do_yu_know">DID YOU KNOW ?</p>
      <p class="know_para">As a movie booking platform, we take pride in delivering a smooth and reliable experience—and it shows: 93% of our users have rated us positively! Your support motivates us to keep improving, offering the best deals, fast bookings, and hassle-free movie nights.</p>
    </div>
    <div class="persentage">
      <div class="center_percentage">
        <p class="rev_percentage">95%</p>

      </div>
    </div>
  </div>
</div>

<div class="login-container">
  <c:if test="${not empty error}">
    <p class="error">${error}</p>
  </c:if>
  <form action="${pageContext.request.contextPath}/login" method="post" class="compact-login-form">
    <div class="form-group">
      <input type="text" id="username" name="username" placeholder="Username" required>
    </div>
    <div class="form-group">
      <input type="password" id="password" name="password" placeholder="Password" required>
    </div>
    <button type="submit">Login</button>
  </form>
</div>


<footer class="movie-footer-black">
  <div class="footer-container">
    <div class="footer-grid">
      <!-- Company Info -->
      <div class="footer-col">
        <h2 class="footer-brand">Cine<span>Book</span></h2>
        <p class="footer-about">Your premium movie booking experience since 2015. Fast, secure, and reliable ticket booking for all major theaters.</p>

      </div>

      <!-- Quick Links -->
      <div class="footer-col">
        <h3 class="footer-title">Explore</h3>
        <ul class="footer-links">
          <li><a href="/movies">Movies</a></li>
          <li><a href="/theaters">News</a></li>
          <li><a href="/upcoming">Upcoming Releases</a></li>
          <li><a href="/events">Feedback</a></li>
          <li><a href="/membership">Offers</a></li>
        </ul>
      </div>

      <!-- Support -->
      <div class="footer-col">
        <h3 class="footer-title">Support</h3>
        <ul class="footer-links">
          <li><a href="/contact">Contact Us</a></li>
          <li><a href="/faq">FAQs</a></li>
          <li><a href="/refund">Refund Policy</a></li>
          <li><a href="/terms">Terms of Service</a></li>
          <li><a href="/privacy">Privacy Policy</a></li>
        </ul>
      </div>

      <!-- Newsletter -->
      <div class="footer-col">
        <h3 class="footer-title">Stay Updated</h3>
        <form class="newsletter-form">
          <input type="email" placeholder="Your email" required>
          <button type="submit">Subscribe</button>
        </form>
        <div class="contact-info">
          <p><i class="fas fa-phone-alt"></i> +1 (800) 555-CINE</p>
          <p><i class="fas fa-envelope"></i> support@cinebook.com</p>
        </div>
      </div>
    </div>

    <div class="footer-bottom">
      <div class="copyright">
        <p>&copy; 2023 CineBook. All rights reserved.</p>
      </div>
      <div class="payment-methods">
        <i class="fab fa-cc-visa" title="Visa"></i>
        <i class="fab fa-cc-mastercard" title="Mastercard"></i>
        <i class="fab fa-cc-amex" title="American Express"></i>
        <i class="fab fa-cc-paypal" title="PayPal"></i>
        <i class="fab fa-cc-apple-pay" title="Apple Pay"></i>
      </div>
    </div>
  </div>
</footer>
</body>
</html>