<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Upcoming Movie List</title>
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

    .page-actions {
      display: flex;
      gap: 1rem;
      margin-bottom: 2rem;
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

    .search-filter-container {
      display: flex;
      gap: 1.5rem;
      margin-bottom: 2rem;
      flex-wrap: wrap;
    }

    .search-form,
    .filter-form {
      display: flex;
      gap: 1rem;
      align-items: center;
      flex-wrap: wrap;
    }

    input[type="text"],
    input[type="date"],
    select {
      padding: 0.75rem 1rem;
      border: 1px solid var(--border);
      border-radius: var(--border-radius);
      font-family: inherit;
      font-size: 0.9375rem;
      transition: var(--transition);
    }

    input[type="text"]:focus,
    input[type="date"]:focus,
    select:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(67, 97, 238, 0.1);
    }

    .movie-table {
      width: 100%;
      border-collapse: collapse;
      background-color: var(--card);
      box-shadow: var(--shadow);
      border-radius: var(--border-radius);
      overflow: hidden;
    }

    .movie-table thead {
      background-color: #f1f3f9;
    }

    .movie-table th {
      padding: 1rem;
      text-align: left;
      font-weight: 600;
      font-size: 0.875rem;
      color: var(--text-light);
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }

    .movie-table td {
      padding: 1rem;
      border-top: 1px solid var(--border);
      font-size: 0.9375rem;
      vertical-align: middle;
    }

    .movie-table tr:hover {
      background-color: #f8f9fe;
    }

    .movie-poster {
      width: 100px;
      height: 140px;
      object-fit: cover;
      border-radius: 4px;
      border: 1px solid var(--border);
    }

    .price-cell {
      font-weight: 600;
      color: var(--primary);
    }

    .actions {
      display: flex;
      gap: 0.75rem;
    }

    .action-link {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      padding: 0.5rem 0.75rem;
      border-radius: 4px;
      font-weight: 500;
      text-decoration: none;
      transition: var(--transition);
      cursor: pointer;
      font-size: 0.8125rem;
    }

    .edit-link {
      background-color: rgba(67, 97, 238, 0.1);
      color: var(--primary);
    }

    .edit-link:hover {
      background-color: rgba(67, 97, 238, 0.2);
    }

    .delete-link {
      background-color: rgba(239, 35, 60, 0.1);
      color: var(--danger);
    }

    .delete-link:hover {
      background-color: rgba(239, 35, 60, 0.2);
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

      .movie-table {
        display: block;
        overflow-x: auto;
      }

      .search-filter-container {
        flex-direction: column;
      }

      .search-form,
      .filter-form {
        flex-direction: column;
        align-items: stretch;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <header>
    <h1>Upcoming Movies Management</h1>
    <div class="page-actions">
      <a href="${pageContext.request.contextPath}/upcoming-movie/add" class="btn btn-primary">
        + Add New Movie
      </a>
      <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline">
        Back to Home
      </a>
    </div>
  </header>

  <div class="search-filter-container">
    <form action="${pageContext.request.contextPath}/upcoming-movie/search" method="get" class="search-form">
      <input type="text" name="query" placeholder="Search by name or description..." required>
      <button type="submit" class="btn btn-outline">Search</button>
    </form>

    <form action="${pageContext.request.contextPath}/upcoming-movie/filter" method="get" class="filter-form">
      <div>
        <label for="startDate">Start Date</label>
        <input type="date" id="startDate" name="startDate" required>
      </div>
      <div>
        <label for="endDate">End Date</label>
        <input type="date" id="endDate" name="endDate" required>
      </div>
      <button type="submit" class="btn btn-outline">Filter</button>
    </form>
  </div>

  <c:choose>
    <c:when test="${empty upcomingMovies}">
      <div class="empty-state">
        <p>No upcoming movies found. Try a different search or add a new movie.</p>
      </div>
    </c:when>
    <c:otherwise>
      <table class="movie-table">
        <thead>
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Release Date</th>
          <th>Description</th>
          <th>Estimated Price</th>
          <th>Poster</th>
          <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="movie" items="${upcomingMovies}">
          <tr>
            <td>${movie.id}</td>
            <td>${movie.name}</td>
            <td>${movie.releaseDate}</td>
            <td>${movie.description}</td>
            <td class="price-cell">$${movie.estimatedPrice}</td>
            <td>
              <img src="${pageContext.request.contextPath}/${movie.posterPath}"
                   alt="${movie.name} Poster"
                   class="movie-poster"
                   onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
            </td>
            <td>
              <div class="actions">
                <a href="${pageContext.request.contextPath}/upcoming-movie/edit?id=${movie.id}"
                   class="action-link edit-link">
                  Edit
                </a>
                <a href="${pageContext.request.contextPath}/upcoming-movie/delete?id=${movie.id}"
                   class="action-link delete-link"
                   onclick="return confirm('Are you sure you want to delete this movie?')">
                  Delete
                </a>
              </div>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>