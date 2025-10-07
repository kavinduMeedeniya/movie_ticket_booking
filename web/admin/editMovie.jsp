<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Edit Movie</title>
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
      min-height: 100vh;
    }

    .container {
      max-width: 800px;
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
    input[type="datetime-local"],
    input[type="file"],
    textarea,
    select {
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
    input[type="datetime-local"]:focus,
    textarea:focus,
    select:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(67, 97, 238, 0.1);
    }

    textarea {
      min-height: 120px;
      resize: vertical;
    }

    .current-poster {
      display: flex;
      align-items: center;
      gap: 1rem;
      margin-top: 0.5rem;
    }

    .current-poster img {
      border-radius: 4px;
      border: 1px solid var(--border);
    }

    .showtime-group {
      display: flex;
      align-items: center;
      gap: 0.5rem;
      margin-bottom: 0.5rem;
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

    .btn-secondary {
      background-color: transparent;
      color: var(--primary);
      border: 1px solid var(--border);
      padding: 0.5rem 1rem;
    }

    .btn-secondary:hover {
      background-color: #f8f9fa;
    }

    .btn-danger {
      background-color: transparent;
      color: var(--danger);
      border: 1px solid var(--danger);
      padding: 0.5rem;
      line-height: 1;
    }

    .btn-danger:hover {
      background-color: rgba(239, 35, 60, 0.05);
    }

    .actions {
      display: flex;
      justify-content: space-between;
      margin-top: 2rem;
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

    @media (max-width: 768px) {
      body {
        padding: 1rem;
      }

      .container {
        padding: 1.5rem;
      }

      .actions {
        flex-direction: column;
        gap: 0.75rem;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <h1>Edit Movie</h1>
  <form action="${pageContext.request.contextPath}/movie/edit" method="post" enctype="multipart/form-data" onsubmit="return validateForm()">
    <input type="hidden" name="id" value="${movie.id}">

    <div class="form-group">
      <label for="title">Title</label>
      <input type="text" id="title" name="title" value="${movie.title}" required>
      <div id="title-error" class="error-message">Title is required</div>
    </div>

    <div class="form-group">
      <label for="poster">Poster Image</label>
      <input type="file" id="poster" name="poster" accept="image/*">
      <div class="current-poster">
        <span>Current:</span>
        <img src="${pageContext.request.contextPath}/${movie.posterPath}"
             alt="Current poster"
             width="100"
             onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
      </div>
    </div>

    <div class="form-group">
      <label for="description">Description</label>
      <textarea id="description" name="description" required>${movie.description}</textarea>
      <div id="description-error" class="error-message">Description is required</div>
    </div>

    <div class="form-group">
      <label for="genre">Genre</label>
      <input type="text" id="genre" name="genre" value="${movie.genre}" required>
      <div id="genre-error" class="error-message">Genre is required</div>
    </div>

    <div class="form-group">
      <label for="duration">Duration (minutes)</label>
      <input type="number" id="duration" name="duration" value="${movie.duration}" min="1" required>
      <div id="duration-error" class="error-message">Valid duration is required</div>
    </div>

    <div class="form-group">
      <label>Showtimes</label>
      <div id="showtimesContainer">
        <c:forEach var="showtime" items="${movie.showtimes}">
          <div class="showtime-group">
            <input type="datetime-local"
                   name="showtimes"
                   value="${showtime.replace(' ', 'T')}"
                   class="showtime-input"
                   required>
            <button type="button" class="btn btn-danger" onclick="removeShowtime(this)">×</button>
          </div>
        </c:forEach>
      </div>
      <button type="button" class="btn btn-secondary" onclick="addShowtime()" style="margin-top: 0.5rem;">
        + Add Another Showtime
      </button>
      <div id="showtimes-error" class="error-message">At least one valid showtime is required</div>
    </div>

    <div class="actions">
      <button type="submit" class="btn btn-primary">Update Movie</button>
      <a href="${pageContext.request.contextPath}/movie" class="back-link">Cancel and return to list</a>
    </div>
  </form>
</div>

<script>
  function addShowtime() {
    const container = document.getElementById('showtimesContainer');
    const div = document.createElement('div');
    div.className = 'showtime-group';

    const input = document.createElement('input');
    input.type = 'datetime-local';
    input.name = 'showtimes';
    input.className = 'showtime-input';
    input.required = true;

    const removeBtn = document.createElement('button');
    removeBtn.type = 'button';
    removeBtn.className = 'btn btn-danger';
    removeBtn.innerHTML = '×';
    removeBtn.onclick = function() {
      container.removeChild(div);
    };

    div.appendChild(input);
    div.appendChild(removeBtn);
    container.appendChild(div);
  }

  function removeShowtime(button) {
    const container = document.getElementById('showtimesContainer');
    if (container.children.length > 1) {
      container.removeChild(button.parentNode);
    } else {
      alert('At least one showtime is required');
    }
  }

  function validateForm() {
    let isValid = true;
    const title = document.getElementById('title').value;
    const description = document.getElementById('description').value;
    const genre = document.getElementById('genre').value;
    const duration = document.getElementById('duration').value;
    const showtimes = document.getElementsByName('showtimes');

    // Reset error messages
    document.querySelectorAll('.error-message').forEach(el => el.style.display = 'none');

    if (!title) {
      document.getElementById('title-error').style.display = 'block';
      isValid = false;
    }

    if (!description) {
      document.getElementById('description-error').style.display = 'block';
      isValid = false;
    }

    if (!genre) {
      document.getElementById('genre-error').style.display = 'block';
      isValid = false;
    }

    if (!duration || duration < 1) {
      document.getElementById('duration-error').style.display = 'block';
      isValid = false;
    }

    let hasValidShowtime = false;
    for (let showtime of showtimes) {
      if (showtime.value.trim()) {
        hasValidShowtime = true;
        break;
      }
    }

    if (!hasValidShowtime) {
      document.getElementById('showtimes-error').style.display = 'block';
      isValid = false;
    }

    return isValid;
  }

  window.onload = function() {
    history.replaceState(null, null, '${pageContext.request.contextPath}/movie');
  };
</script>
</body>
</html>