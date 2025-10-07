<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>${movie.title} | Cinema Booking</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <style>
    :root {
      --primary: #3a86ff;
      --primary-dark: #2667cc;
      --secondary: #8338ec;
      --light: #f8f9fa;
      --dark: #212529;
      --gray: #6c757d;
      --light-gray: #e9ecef;
      --border-radius: 8px;
      --box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
      --transition: all 0.3s ease;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', sans-serif;
      background-color: #f5f7fa;
      color: var(--dark);
      line-height: 1.6;
    }

    .container {
      max-width: 1000px;
      margin: 2rem auto;
      padding: 2rem;
      background: white;
      border-radius: var(--border-radius);
      box-shadow: var(--box-shadow);
    }

    .movie-header {
      display: flex;
      gap: 2rem;
      margin-bottom: 2rem;
    }

    .movie-poster-container {
      flex: 0 0 300px;
    }

    .movie-poster {
      width: 100%;
      height: 450px;
      object-fit: cover;
      border-radius: var(--border-radius);
      box-shadow: var(--box-shadow);
    }

    .movie-info {
      flex: 1;
    }

    .movie-title {
      font-size: 2rem;
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 1rem;
    }

    .movie-meta {
      display: flex;
      gap: 1.5rem;
      margin-bottom: 1.5rem;
      color: var(--gray);
    }

    .movie-meta-item {
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .movie-description {
      margin-bottom: 2rem;
      line-height: 1.7;
    }

    .section-title {
      font-size: 1.5rem;
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 1.5rem;
      padding-bottom: 0.5rem;
      border-bottom: 1px solid var(--light-gray);
    }

    .booking-form {
      background: #f8f9fa;
      padding: 2rem;
      border-radius: var(--border-radius);
      margin-top: 2rem;
    }

    .form-group {
      display: flex;
      gap: 1rem;
      align-items: center;
    }

    select {
      padding: 0.75rem 1rem;
      font-size: 1rem;
      border: 1px solid var(--light-gray);
      border-radius: var(--border-radius);
      background-color: white;
      flex: 1;
      max-width: 300px;
      cursor: pointer;
      transition: var(--transition);
    }

    select:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(58, 134, 255, 0.2);
    }

    .btn {
      padding: 0.75rem 1.5rem;
      font-size: 1rem;
      font-weight: 500;
      color: white;
      background-color: var(--primary);
      border: none;
      border-radius: var(--border-radius);
      cursor: pointer;
      transition: var(--transition);
    }

    .btn:hover {
      background-color: var(--primary-dark);
      transform: translateY(-2px);
    }

    .btn i {
      margin-right: 0.5rem;
    }

    .back-link {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      color: var(--primary);
      text-decoration: none;
      margin-top: 2rem;
      font-weight: 500;
      transition: var(--transition);
    }

    .back-link:hover {
      color: var(--primary-dark);
    }

    @media (max-width: 900px) {
      .movie-header {
        flex-direction: column;
      }

      .movie-poster-container {
        flex: 0 0 auto;
        max-width: 300px;
        margin: 0 auto;
      }

      .form-group {
        flex-direction: column;
        align-items: flex-start;
      }

      select {
        max-width: 100%;
        width: 100%;
      }

      .btn {
        width: 100%;
      }
    }

    @media (max-width: 480px) {
      .container {
        padding: 1.5rem;
      }

      .movie-poster {
        height: 350px;
      }

      .movie-title {
        font-size: 1.7rem;
      }

      .movie-meta {
        flex-direction: column;
        gap: 0.5rem;
      }

      .booking-form {
        padding: 1.5rem;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="movie-header">
    <div class="movie-poster-container">
      <img src="${pageContext.request.contextPath}/${movie.posterPath}"
           alt="${movie.title}"
           class="movie-poster"
           onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
    </div>
    <div class="movie-info">
      <h1 class="movie-title">${movie.title}</h1>
      <div class="movie-meta">
        <span class="movie-meta-item">
          <i class="fas fa-film"></i>
          ${movie.genre}
        </span>
        <span class="movie-meta-item">
          <i class="fas fa-clock"></i>
          ${movie.duration} minutes
        </span>
      </div>
      <p class="movie-description">${movie.description}</p>
    </div>
  </div>

  <h2 class="section-title">Book Your Tickets</h2>
  <div class="booking-form">
    <form action="${pageContext.request.contextPath}/booking/seat" method="get">
      <input type="hidden" name="movieId" value="${movie.id}">
      <div class="form-group">
        <select name="showtime" required>
          <c:forEach var="showtime" items="${movie.showtimes}">
            <option value="${showtime}">${showtime}</option>
          </c:forEach>
        </select>
        <button type="submit" class="btn">
          <i class="fas fa-ticket-alt"></i> Select Seats
        </button>
      </div>
    </form>
  </div>

  <a href="${pageContext.request.contextPath}/booking" class="back-link">
    <i class="fas fa-arrow-left"></i> Back to Movies
  </a>
</div>
</body>
</html>