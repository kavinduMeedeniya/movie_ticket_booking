<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Booking Confirmation</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
  <style>
    :root {
      --primary: #4361ee;
      --primary-dark: #3a56d4;
      --success: #4cc9f0;
      --text: #2b2d42;
      --text-light: #8d99ae;
      --background: #f8f9fa;
      --card: #ffffff;
      --border: #e9ecef;
      --shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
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
      padding: 0;
      margin: 0;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    .container {
      max-width: 640px;
      margin: 2rem auto;
      padding: 2rem;
      background-color: var(--card);
      border-radius: 16px;
      box-shadow: var(--shadow);
      border: 1px solid var(--border);
    }

    .confirmation-header {
      text-align: center;
      margin-bottom: 2.5rem;
    }

    .confirmation-icon {
      width: 80px;
      height: 80px;
      margin: 0 auto 1.5rem;
      display: flex;
      align-items: center;
      justify-content: center;
      background-color: #e8f7fe;
      border-radius: 50%;
      color: var(--success);
      font-size: 2.5rem;
      font-weight: 300;
    }

    h1 {
      font-size: 1.75rem;
      font-weight: 600;
      color: var(--text);
      margin-bottom: 0.75rem;
    }

    .subtitle {
      color: var(--text-light);
      font-size: 1rem;
      font-weight: 400;
    }

    .confirmation-details {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 1.5rem;
      margin-bottom: 2.5rem;
    }

    .detail-item {
      margin-bottom: 0.5rem;
    }

    .detail-label {
      font-size: 0.875rem;
      color: var(--text-light);
      font-weight: 500;
      display: block;
      margin-bottom: 0.25rem;
    }

    .detail-value {
      font-size: 1rem;
      font-weight: 500;
      color: var(--text);
    }

    .price-value {
      font-size: 1.25rem;
      color: var(--primary);
      font-weight: 600;
    }

    .actions {
      display: flex;
      justify-content: center;
      margin-top: 2rem;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      padding: 0.75rem 1.5rem;
      border-radius: 8px;
      font-weight: 500;
      text-decoration: none;
      transition: all 0.2s ease;
      cursor: pointer;
    }

    .btn-primary {
      background-color: var(--primary);
      color: white;
      border: none;
    }

    .btn-primary:hover {
      background-color: var(--primary-dark);
      transform: translateY(-1px);
    }

    .divider {
      height: 1px;
      background-color: var(--border);
      margin: 1.5rem 0;
    }

    .thank-you {
      text-align: center;
      color: var(--text-light);
      font-size: 0.875rem;
      margin-top: 1.5rem;
    }

    @media (max-width: 768px) {
      .container {
        margin: 1rem;
        padding: 1.5rem;
        border-radius: 12px;
      }

      .confirmation-details {
        grid-template-columns: 1fr;
        gap: 1rem;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="confirmation-header">
    <div class="confirmation-icon">✓</div>
    <h1>Booking Confirmed</h1>
    <p class="subtitle">Your tickets have been successfully reserved</p>
  </div>

  <div class="confirmation-details">
    <div class="detail-item">
      <span class="detail-label">Booking ID</span>
      <span class="detail-value">${booking.id}</span>
    </div>
    <div class="detail-item">
      <span class="detail-label">Movie ID</span>
      <span class="detail-value">${booking.movieId}</span>
    </div>
    <div class="detail-item">
      <span class="detail-label">Showtime</span>
      <span class="detail-value">${booking.showtime}</span>
    </div>
    <div class="detail-item">
      <span class="detail-label">Seats</span>
      <span class="detail-value">${booking.selectedSeats}</span>
    </div>
    <div class="detail-item">
      <span class="detail-label">Booking Time</span>
      <span class="detail-value">${booking.bookingTime}</span>
    </div>
    <div class="detail-item">
      <span class="detail-label">Total Price</span>
      <span class="detail-value price-value">$${booking.price}</span>
    </div>
  </div>

  <div class="divider"></div>

  <div class="actions">
    <a href="${pageContext.request.contextPath}/booking" class="btn btn-primary">
      Back to Movies
    </a>
  </div>

  <p class="thank-you">Thank you for your booking. Enjoy the show!</p>
</div>
</body>
</html>