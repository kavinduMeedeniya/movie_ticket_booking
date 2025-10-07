<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Edit News</title>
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
    input[type="file"],
    textarea {
      width: 100%;
      padding: 0.75rem 1rem;
      border: 1px solid var(--border);
      border-radius: var(--border-radius);
      font-family: inherit;
      font-size: 0.9375rem;
      transition: var(--transition);
    }

    input[type="text"]:focus,
    textarea:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(67, 97, 238, 0.1);
    }

    textarea {
      min-height: 150px;
      resize: vertical;
    }

    .current-image {
      display: flex;
      align-items: center;
      gap: 1rem;
      margin-top: 0.5rem;
    }

    .current-image img {
      border-radius: 4px;
      border: 1px solid var(--border);
      max-width: 150px;
    }

    .no-image {
      color: var(--text-light);
      font-style: italic;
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

    .actions {
      display: flex;
      justify-content: space-between;
      margin-top: 2rem;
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
  <script>
    function validateForm() {
      let isValid = true;
      const topic = document.getElementById('topic').value;
      const description = document.getElementById('description').value;

      // Reset error messages
      document.querySelectorAll('.error-message').forEach(el => el.style.display = 'none');

      if (!topic) {
        document.getElementById('topic-error').style.display = 'block';
        isValid = false;
      }

      if (!description) {
        document.getElementById('description-error').style.display = 'block';
        isValid = false;
      }

      return isValid;
    }

    window.onload = function() {
      history.replaceState(null, null, '${pageContext.request.contextPath}/news');
    };
  </script>
</head>
<body>
<div class="container">
  <h1>Edit News</h1>
  <form action="${pageContext.request.contextPath}/news/edit" method="post" enctype="multipart/form-data" onsubmit="return validateForm()">
    <input type="hidden" name="id" value="${news.id}">

    <div class="form-group">
      <label for="topic">Topic</label>
      <input type="text" id="topic" name="topic" value="${news.topic}" required>
      <div id="topic-error" class="error-message">Topic is required</div>
    </div>

    <div class="form-group">
      <label for="description">Description</label>
      <textarea id="description" name="description" required>${news.description}</textarea>
      <div id="description-error" class="error-message">Description is required</div>
    </div>

    <div class="form-group">
      <label for="image">Image</label>
      <input type="file" id="image" name="image" accept="image/*">
      <div class="current-image">
        <span>Current:</span>
        <c:choose>
          <c:when test="${not empty news.image}">
            <img src="${pageContext.request.contextPath}/${news.image}"
                 alt="${news.topic}"
                 onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
          </c:when>
          <c:otherwise>
            <span class="no-image">No image</span>
          </c:otherwise>
        </c:choose>
      </div>
    </div>

    <div class="actions">
      <button type="submit" class="btn btn-primary">Update News</button>
      <a href="${pageContext.request.contextPath}/news" class="back-link">Cancel and return to list</a>
    </div>
  </form>
</div>
</body>
</html>