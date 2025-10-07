<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Customer Feedback | Cinema</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <style>
    :root {
      --primary: #3a86ff;
      --primary-dark: #2667cc;
      --accent: #ff6b6b;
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
      margin: 3rem auto;
      padding: 2rem;
      background: white;
      border-radius: var(--border-radius);
      box-shadow: var(--box-shadow);
    }

    .page-header {
      margin-bottom: 2.5rem;
      padding-bottom: 1.5rem;
      border-bottom: 1px solid var(--light-gray);
    }

    .page-title {
      font-size: 2rem;
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 0.5rem;
    }

    .back-link {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      color: var(--primary);
      text-decoration: none;
      font-weight: 500;
      transition: var(--transition);
      margin-bottom: 1.5rem;
    }

    .back-link:hover {
      color: var(--primary-dark);
    }

    .section-title {
      font-size: 1.5rem;
      font-weight: 600;
      color: var(--dark);
      margin: 2rem 0 1.5rem;
    }

    .feedback-form {
      margin-bottom: 3rem;
    }

    .form-group {
      margin-bottom: 1.5rem;
    }

    label {
      display: block;
      font-weight: 500;
      margin-bottom: 0.5rem;
      color: var(--dark);
    }

    input[type="text"],
    textarea {
      width: 100%;
      padding: 0.75rem 1rem;
      border: 1px solid var(--light-gray);
      border-radius: var(--border-radius);
      font-family: 'Inter', sans-serif;
      font-size: 1rem;
      transition: var(--transition);
    }

    input[type="text"]:focus,
    textarea:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(58, 134, 255, 0.2);
    }

    textarea {
      min-height: 150px;
      resize: vertical;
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
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
    }

    .btn:hover {
      background-color: var(--primary-dark);
      transform: translateY(-2px);
    }

    .error-message {
      color: var(--accent);
      font-size: 0.9rem;
      margin-top: 0.25rem;
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .feedback-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
      gap: 1.5rem;
      margin-top: 2rem;
    }

    .feedback-card {
      background: white;
      border-radius: var(--border-radius);
      padding: 1.5rem;
      box-shadow: var(--box-shadow);
      border-left: 4px solid var(--primary);
    }

    .feedback-user {
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 0.5rem;
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .feedback-user i {
      color: var(--primary);
    }

    .feedback-content {
      color: var(--gray);
      line-height: 1.6;
    }

    .empty-state {
      text-align: center;
      padding: 2rem;
      background: var(--light);
      border-radius: var(--border-radius);
    }

    .empty-state p {
      color: var(--gray);
      margin-top: 0.5rem;
    }

    @media (max-width: 768px) {
      .container {
        margin: 1.5rem;
        padding: 1.5rem;
      }

      .page-title {
        font-size: 1.7rem;
      }

      .section-title {
        font-size: 1.3rem;
      }
    }

    @media (max-width: 480px) {
      .feedback-grid {
        grid-template-columns: 1fr;
      }

      .btn {
        width: 100%;
        justify-content: center;
      }
    }
  </style>
  <script>
    function validateForm() {
      const name = document.getElementById('name').value.trim();
      const feedback = document.getElementById('feedback').value.trim();

      if (!name) {
        showError('nameError', 'Please enter your name');
        return false;
      }

      if (!feedback) {
        showError('feedbackError', 'Please enter your feedback');
        return false;
      }

      return true;
    }

    function showError(id, message) {
      const errorElement = document.getElementById(id);
      errorElement.textContent = message;
      errorElement.style.display = 'flex';
    }
  </script>
</head>
<body>
<div class="container">
  <div class="page-header">
    <h1 class="page-title">Customer Feedback</h1>
    <a href="${pageContext.request.contextPath}/index.jsp" class="back-link">
      <i class="fas fa-arrow-left"></i> Back to Home
    </a>
  </div>

  <div class="feedback-form">
    <h2 class="section-title">Share Your Experience</h2>
    <c:if test="${not empty error}">
      <div class="error-message">
        <i class="fas fa-exclamation-circle"></i> ${error}
      </div>
    </c:if>
    <form action="${pageContext.request.contextPath}/user/feedback" method="post" onsubmit="return validateForm()">
      <div class="form-group">
        <label for="name">Your Name</label>
        <input type="text" id="name" name="name" placeholder="Enter your name">
        <div id="nameError" class="error-message" style="display: none;"></div>
      </div>
      <div class="form-group">
        <label for="feedback">Your Feedback</label>
        <textarea id="feedback" name="feedback" placeholder="Share your thoughts about your experience"></textarea>
        <div id="feedbackError" class="error-message" style="display: none;"></div>
      </div>
      <button type="submit" class="btn">
        <i class="fas fa-paper-plane"></i> Submit Feedback
      </button>
    </form>
  </div>

  <h2 class="section-title">What Our Customers Say</h2>
  <c:choose>
    <c:when test="${empty feedbackList}">
      <div class="empty-state">
        <h3>No Feedback Yet</h3>
        <p>Be the first to share your experience!</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="feedback-grid">
        <c:forEach var="feedback" items="${feedbackList}">
          <div class="feedback-card">
            <div class="feedback-user">
              <i class="fas fa-user"></i> ${feedback.name}
            </div>
            <p class="feedback-content">${feedback.feedback}</p>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>