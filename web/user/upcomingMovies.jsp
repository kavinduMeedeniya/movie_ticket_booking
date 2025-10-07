<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Upcoming Movies | CineBook</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
  <style>
    :root {
      --primary: #2c3e50;
      --secondary: #34495e;
      --accent: #e74c3c;
      --light: #ecf0f1;
      --dark: #2c3e50;
      --text: #333;
      --text-light: #7f8c8d;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Inter', sans-serif;
      line-height: 1.6;
      color: var(--text);
      background-color: #f9f9f9;
      padding: 0;
    }

    .container {
      max-width: 1200px;
      margin: 0 auto;
      padding: 2rem;
    }

    header {
      text-align: center;
      margin-bottom: 3rem;
      padding-bottom: 1.5rem;
      border-bottom: 1px solid #eee;
    }

    h1 {
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 1rem;
      font-size: 2.5rem;
    }

    .subtitle {
      color: var(--text-light);
      max-width: 700px;
      margin: 0 auto 2rem;
      font-size: 1.1rem;
    }

    .btn {
      display: inline-block;
      background: var(--primary);
      color: white;
      padding: 0.8rem 1.8rem;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      text-decoration: none;
      font-size: 1rem;
      font-weight: 500;
      transition: all 0.3s ease;
      margin-bottom: 2rem;
    }

    .btn:hover {
      background: var(--secondary);
      transform: translateY(-2px);
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }

    .movie-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
      gap: 2rem;
      margin-top: 2rem;
    }

    .movie-card {
      background: white;
      border-radius: 8px;
      overflow: hidden;
      box-shadow: 0 4px 12px rgba(0,0,0,0.08);
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .movie-card:hover {
      transform: translateY(-8px);
      box-shadow: 0 12px 24px rgba(0,0,0,0.12);
    }

    .movie-poster {
      width: 100%;
      height: 350px;
      object-fit: cover;
      border-bottom: 1px solid #eee;
    }

    .movie-info {
      padding: 1.5rem;
    }

    .movie-title {
      font-size: 1.2rem;
      font-weight: 600;
      margin-bottom: 0.5rem;
      color: var(--dark);
    }

    .movie-meta {
      display: flex;
      justify-content: space-between;
      margin-bottom: 1rem;
      font-size: 0.9rem;
      color: var(--text-light);
    }

    .movie-price {
      color: var(--accent);
      font-weight: 600;
    }

    .movie-description {
      font-size: 0.95rem;
      color: var(--text);
      margin-top: 0.5rem;
      display: -webkit-box;
      -webkit-line-clamp: 3;
      -webkit-box-orient: vertical;
      overflow: hidden;
    }

    .empty-state {
      text-align: center;
      padding: 4rem;
      color: var(--text-light);
    }

    @media (max-width: 768px) {
      .movie-grid {
        grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
      }

      .movie-poster {
        height: 280px;
      }
    }

    @media (max-width: 480px) {
      .container {
        padding: 1.5rem;
      }

      h1 {
        font-size: 2rem;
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
    <h1>Coming Soon to Theaters</h1>
    <p class="subtitle">Discover the most anticipated movies coming to our cinemas. Be the first to experience these exciting new releases.</p>
    <a href="${pageContext.request.contextPath}/index.jsp" class="btn">← Back to Home</a>
  </header>

  <c:choose>
    <c:when test="${empty upcomingMovies}">
      <div class="empty-state">
        <p>No upcoming movies announced yet. Check back soon for updates!</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="movie-grid">
        <c:forEach var="movie" items="${upcomingMovies}">
          <div class="movie-card">
            <img src="${pageContext.request.contextPath}/${movie.posterPath}" alt="${movie.name}" class="movie-poster">
            <div class="movie-info">
              <h3 class="movie-title">${movie.name}</h3>
              <div class="movie-meta">
                <span>${movie.releaseDate}</span>
                <span class="movie-price">$${movie.estimatedPrice}</span>
              </div>
              <p class="movie-description">${movie.description}</p>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>