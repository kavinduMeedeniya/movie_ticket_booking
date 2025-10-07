<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Edit Booking</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
  <style>
    :root {
      --primary: #4361ee;
      --primary-dark: #3a56d4;
      --danger: #ef233c;
      --success: #4cc9f0;
      --text: #2b2d42;
      --text-light: #8d99ae;
      --background: #f8f9fa;
      --card: #ffffff;
      --border: #e9ecef;
      --border-radius: 8px;
      --shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
      --transition: all 0.2s ease;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      background-color: var(--background);
      color: var(--text);
      line-height: 1.6;
      padding: 2rem;
      margin: 0;
      min-height: 100vh;
    }

    .container {
      max-width: 600px;
      margin: 0 auto;
      padding: 2.5rem;
      background-color: var(--card);
      border-radius: var(--border-radius);
      box-shadow: var(--shadow);
      border: 1px solid var(--border);
    }

    h1 {
      font-size: 1.75rem;
      font-weight: 600;
      color: var(--text);
      margin-bottom: 2rem;
      text-align: center;
    }

    .form-group {
      margin-bottom: 1.5rem;
    }

    label {
      display: block;
      margin-bottom: 0.5rem;
      font-weight: 500;
      font-size: 0.9375rem;
      color: var(--text);
    }

    input[type="text"],
    input[type="number"],
    input[type="datetime-local"] {
      width: 100%;
      padding: 0.75rem 1rem;
      border: 1px solid var(--border);
      border-radius: var(--border-radius);
      font-family: inherit;
      font-size: 0.9375rem;
      transition: var(--transition);
    }

    input[type="text"]:focus,
    input[type="number"]:focus,
    input[type="datetime-local"]:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(67, 97, 238, 0.1);
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      padding: 0.75rem 1.5rem;
      border-radius: var(--border-radius);
      font-weight: 500;
      text-decoration: none;
      transition: var(--transition);
      cursor: pointer;
      font-size: 0.9375rem;
      border: none;
    }

    .btn-primary {
      background-color: var(--primary);
      color: white;
    }

    .btn-primary:hover {
      background-color: var(--primary-dark);
      transform: translateY(-1px);
    }

    .back-link {
      display: inline-block;
      margin-top: 1.5rem;
      color: var(--primary);
      text-decoration: none;
      font-weight: 500;
      font-size: 0.9375rem;
      transition: var(--transition);
    }

    .back-link:hover {
      text-decoration: underline;
    }

    .error-message {
      color: var(--danger);
      font-size: 0.875rem;
      margin-top: 0.25rem;
      display: none;
    }

    .price-input {
      position: relative;
    }

    .price-input::before {
      content: '$';
      position: absolute;
      left: 1rem;
      top: 50%;
      transform: translateY(-50%);
      color: var(--text-light);
      font-size: 0.9375rem;
    }

    .price-input input {
      padding-left: 1.8rem;
    }

    @media (max-width: 768px) {
      body {
        padding: 1rem;
      }

      .container {
        padding: 1.5rem;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <h1>Edit Booking</h1>
  <form action="${pageContext.request.contextPath}/booking/edit" method="post" onsubmit="return validateForm()">
    <input type="hidden" name="id" value="${booking.id}">

    <div class="form-group">
      <label for="movieId">Movie ID</label>
      <input type="number" id="movieId" name="movieId" value="${booking.movieId}" required min="1">
      <div id="movieId-error" class="error-message">Valid movie ID is required</div>
    </div>

    <div class="form-group">
      <label for="showtime">Showtime</label>
      <input type="datetime-local" id="showtime" name="showtime" value="${booking.showtime.replace(' ', 'T')}" required>
      <div id="showtime-error" class="error-message">Showtime is required</div>
    </div>

    <div class="form-group">
      <label for="selectedSeats">Selected Seats</label>
      <input type="text" id="selectedSeats" name="selectedSeats" value="${selectedSeatsStr}"
             placeholder="Comma-separated (e.g., A1,A2)" required>
      <div id="seats-error" class="error-message">At least one seat is required</div>
    </div>

    <div class="form-group price-input">
      <label for="price">Price</label>
      <input type="number" id="price" name="price" step="0.01" value="${booking.price}" required min="0">
      <div id="price-error" class="error-message">Valid price is required</div>
    </div>

    <div class="form-group">
      <label for="bookingTime">Booking Time</label>
      <input type="datetime-local" id="bookingTime" name="bookingTime" value="${bookingTimeStr}" required>
      <div id="bookingTime-error" class="error-message">Booking time is required</div>
    </div>

    <button type="submit" class="btn btn-primary">Update Booking</button>
    <a href="${pageContext.request.contextPath}/booking/admin" class="back-link">Cancel and return to list</a>
  </form>
</div>

<script>
  function validateForm() {
    let isValid = true;
    const movieId = document.getElementById('movieId').value;
    const showtime = document.getElementById('showtime').value;
    const seats = document.getElementById('selectedSeats').value;
    const price = document.getElementById('price').value;
    const bookingTime = document.getElementById('bookingTime').value;

    // Reset error messages
    document.querySelectorAll('.error-message').forEach(el => el.style.display = 'none');

    if (!movieId || movieId <= 0) {
      document.getElementById('movieId-error').style.display = 'block';
      isValid = false;
    }

    if (!showtime) {
      document.getElementById('showtime-error').style.display = 'block';
      isValid = false;
    }

    if (!seats) {
      document.getElementById('seats-error').style.display = 'block';
      isValid = false;
    }

    if (!price || price < 0) {
      document.getElementById('price-error').style.display = 'block';
      isValid = false;
    }

    if (!bookingTime) {
      document.getElementById('bookingTime-error').style.display = 'block';
      isValid = false;
    }

    return isValid;
  }
</script>
</body>
</html>