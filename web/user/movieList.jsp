<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Now Showing | Cinema Booking</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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
      max-width: 1200px;
      margin: 2rem auto;
      padding: 0 1.5rem;
    }

    header {
      text-align: center;
      margin-bottom: 3rem;
    }

    h1 {
      font-size: 2.2rem;
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 1rem;
    }

    .subtitle {
      font-size: 1.1rem;
      color: var(--gray);
      max-width: 700px;
      margin: 0 auto 2rem;
    }

    .movie-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
      gap: 1.5rem;
      margin: 3rem 0;
    }

    .movie-card {
      background: white;
      border-radius: var(--border-radius);
      overflow: hidden;
      box-shadow: var(--box-shadow);
      transition: var(--transition);
      display: flex;
      flex-direction: column;
    }

    .movie-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
    }

    .movie-poster {
      width: 100%;
      height: 320px;
      object-fit: cover;
    }

    .movie-details {
      padding: 1.25rem;
      flex-grow: 1;
      display: flex;
      flex-direction: column;
    }

    .movie-title {
      font-size: 1.1rem;
      font-weight: 600;
      margin-bottom: 0.5rem;
      color: var(--dark);
    }

    .movie-meta {
      font-size: 0.85rem;
      color: var(--gray);
      margin-bottom: 1rem;
      display: flex;
      gap: 0.5rem;
    }

    .movie-meta span {
      display: flex;
      align-items: center;
    }

    .movie-meta span:not(:last-child):after {
      content: "•";
      margin-left: 0.5rem;
    }

    .btn {
      display: inline-block;
      padding: 0.75rem 1.5rem;
      background-color: var(--primary);
      color: white;
      text-decoration: none;
      border-radius: var(--border-radius);
      font-weight: 500;
      text-align: center;
      transition: var(--transition);
      margin-top: auto;
    }

    .btn:hover {
      background-color: var(--primary-dark);
    }

    .empty-state {
      text-align: center;
      padding: 3rem;
      background: white;
      border-radius: var(--border-radius);
      box-shadow: var(--box-shadow);
    }

    .empty-state p {
      color: var(--gray);
      margin-top: 1rem;
    }

    @media (max-width: 768px) {
      .movie-grid {
        grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
      }

      .movie-poster {
        height: 260px;
      }
    }

    @media (max-width: 480px) {
      h1 {
        font-size: 1.8rem;
      }

      .subtitle {
        font-size: 1rem;
      }

      .movie-grid {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <header>
    <h1>Now Showing</h1>
    <p class="subtitle">Book your tickets today for an unforgettable cinematic experience. Choose from our latest blockbusters and reserve your perfect seats.</p>
  </header>

  <c:choose>
    <c:when test="${empty movies}">
      <div class="empty-state">
        <h3>No Movies Available</h3>
        <p>Check back soon for upcoming releases.</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="movie-grid">
        <c:forEach var="movie" items="${movies}">
          <div class="movie-card">
            <img src="${pageContext.request.contextPath}/${movie.posterPath}"
                 alt="${movie.title}"
                 class="movie-poster"
                 onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
            <div class="movie-details">
              <h3 class="movie-title">${movie.title}</h3>
              <div class="movie-meta">
                <span>${movie.genre}</span>
                <span>${movie.duration} min</span>
              </div>
              <a href="${pageContext.request.contextPath}/booking/details?id=${movie.id}" class="btn">Book Now</a>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>