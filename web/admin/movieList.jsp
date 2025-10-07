<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Movie List</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
  <style>
    :root {
      --primary: #4361ee;
      --primary-dark: #3a56d4;
      --danger: #ef233c;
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
    }

    .container {
      max-width: 1200px;
      margin: 0 auto;
    }

    header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 2rem;
      flex-wrap: wrap;
      gap: 1rem;
    }

    h1 {
      font-size: 1.75rem;
      font-weight: 600;
      color: var(--text);
    }

    .actions {
      display: flex;
      gap: 1rem;
      flex-wrap: wrap;
    }

    .search-filter {
      display: flex;
      gap: 1rem;
      margin-bottom: 2rem;
      flex-wrap: wrap;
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

    .btn-outline {
      background-color: transparent;
      color: var(--primary);
      border: 1px solid var(--primary);
    }

    .btn-outline:hover {
      background-color: rgba(67, 97, 238, 0.05);
    }

    .btn-danger {
      background-color: transparent;
      color: var(--danger);
      border: 1px solid var(--danger);
    }

    .btn-danger:hover {
      background-color: rgba(239, 35, 60, 0.05);
    }

    input[type="text"],
    select {
      padding: 0.75rem 1rem;
      border: 1px solid var(--border);
      border-radius: var(--border-radius);
      font-family: inherit;
      font-size: 0.9375rem;
      transition: var(--transition);
      min-width: 200px;
    }

    input[type="text"]:focus,
    select:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(67, 97, 238, 0.1);
    }

    .movie-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 2rem;
    }

    .movie-card {
      background-color: var(--card);
      border-radius: var(--border-radius);
      overflow: hidden;
      box-shadow: var(--shadow);
      border: 1px solid var(--border);
      transition: var(--transition);
    }

    .movie-card:hover {
      transform: translateY(-4px);
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    }

    .movie-poster {
      width: 100%;
      height: 380px;
      object-fit: cover;
      border-bottom: 1px solid var(--border);
    }

    .movie-content {
      padding: 1.25rem;
    }

    .movie-title {
      font-size: 1.125rem;
      font-weight: 600;
      margin-bottom: 0.5rem;
      color: var(--text);
    }

    .movie-meta {
      font-size: 0.875rem;
      color: var(--text-light);
      margin-bottom: 1rem;
    }

    .movie-actions {
      display: flex;
      gap: 0.75rem;
    }

    .empty-state {
      text-align: center;
      padding: 3rem;
      color: var(--text-light);
      background-color: var(--card);
      border-radius: var(--border-radius);
      border: 1px dashed var(--border);
    }

    @media (max-width: 768px) {
      body {
        padding: 1rem;
      }

      .search-filter {
        flex-direction: column;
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
    <h1>Movie Catalog</h1>
    <div class="actions">
      <a href="${pageContext.request.contextPath}/movie/add" class="btn btn-primary">
        + Add New Movie
      </a>
    </div>
  </header>

  <div class="search-filter">
    <form action="${pageContext.request.contextPath}/movie/search" method="get" style="display: flex; gap: 1rem;">
      <input type="text" name="query" placeholder="Search by title or genre">
      <button type="submit" class="btn btn-outline">Search</button>
    </form>
    <form action="${pageContext.request.contextPath}/movie/filter" method="get" style="display: flex; gap: 1rem;">
      <select name="genre">
        <option value="">All Genres</option>
        <option value="Action">Action</option>
        <option value="Comedy">Comedy</option>
        <option value="Drama">Drama</option>
        <option value="Sci-Fi">Sci-Fi</option>
        <option value="Horror">Horror</option>
        <option value="Thriller">Thriller</option>
      </select>
      <button type="submit" class="btn btn-outline">Filter</button>
    </form>
  </div>

  <c:choose>
    <c:when test="${empty movies}">
      <div class="empty-state">
        <p>No movies found. Try a different search or add a new movie.</p>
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
            <div class="movie-content">
              <h3 class="movie-title">${movie.title}</h3>
              <p class="movie-meta">${movie.genre} • ${movie.duration} mins</p>
              <div class="movie-actions">
                <a href="${pageContext.request.contextPath}/movie/edit?id=${movie.id}" class="btn btn-outline">Edit</a>
                <a href="${pageContext.request.contextPath}/movie/delete?id=${movie.id}"
                   class="btn btn-danger"
                   onclick="return confirm('Are you sure you want to delete this movie?')">Delete</a>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>