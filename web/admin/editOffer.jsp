<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head>
  <title>Edit Offer</title>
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
    input[type="date"],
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
    input[type="date"]:focus,
    textarea:focus {
      outline: none;
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(67, 97, 238, 0.1);
    }

    textarea {
      min-height: 120px;
      resize: vertical;
    }

    .discount-input {
      position: relative;
    }

    .discount-input::after {
      content: '%';
      position: absolute;
      right: 1rem;
      top: 50%;
      transform: translateY(-50%);
      color: var(--text-light);
      font-size: 0.9375rem;
    }

    .discount-input input {
      padding-right: 2rem;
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

    .date-container {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 1rem;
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

      .date-container {
        grid-template-columns: 1fr;
      }
    }
  </style>
  <script>
    function validateForm() {
      let isValid = true;
      const offerTitle = document.getElementById('offerTitle').value.trim();
      const discountValue = document.getElementById('discountValue').value.trim();
      const offerDescription = document.getElementById('offerDescription').value.trim();
      const startDate = document.getElementById('startDate').value;
      const endDate = document.getElementById('endDate').value;
      const today = new Date().toISOString().split('T')[0];

      // Reset error messages
      document.querySelectorAll('.error-message').forEach(el => el.style.display = 'none');

      if (!offerTitle) {
        document.getElementById('offerTitle-error').style.display = 'block';
        isValid = false;
      }

      if (!discountValue || isNaN(discountValue) {
        document.getElementById('discountValue-error').style.display = 'block';
        isValid = false;
      }

      if (!offerDescription) {
        document.getElementById('offerDescription-error').style.display = 'block';
        isValid = false;
      }

      if (!startDate) {
        document.getElementById('startDate-error').style.display = 'block';
        isValid = false;
      } else if (startDate < today) {
        document.getElementById('startDate-error').textContent = 'Start date cannot be in the past';
        document.getElementById('startDate-error').style.display = 'block';
        isValid = false;
      }

      if (!endDate) {
        document.getElementById('endDate-error').style.display = 'block';
        isValid = false;
      } else if (endDate < startDate) {
        document.getElementById('endDate-error').textContent = 'End date must be after start date';
        document.getElementById('endDate-error').style.display = 'block';
        isValid = false;
      }

      return isValid;
    }

    window.onload = function() {
      history.replaceState(null, null, '${pageContext.request.contextPath}/offer');
    };
  </script>
</head>
<body>
<div class="container">
  <h1>Edit Offer</h1>
  <form action="${pageContext.request.contextPath}/offer/edit" method="post" enctype="multipart/form-data" onsubmit="return validateForm()">
    <input type="hidden" name="id" value="${offer.id}">

    <div class="form-group">
      <label for="offerTitle">Offer Title</label>
      <input type="text" id="offerTitle" name="offerTitle" value="${offer.offerTitle}" required>
      <div id="offerTitle-error" class="error-message">Offer title is required</div>
    </div>

    <div class="form-group discount-input">
      <label for="discountValue">Discount Value</label>
      <input type="text" id="discountValue" name="discountValue" value="${offer.discountValue}" required>
      <div id="discountValue-error" class="error-message">Valid discount value is required</div>
    </div>

    <div class="form-group">
      <label for="offerDescription">Offer Description</label>
      <textarea id="offerDescription" name="offerDescription" required>${offer.offerDescription}</textarea>
      <div id="offerDescription-error" class="error-message">Description is required</div>
    </div>

    <div class="form-group date-container">
      <div>
        <label for="startDate">Start Date</label>
        <input type="date" id="startDate" name="startDate" value="<fmt:formatDate value='${offer.startDate}' pattern='yyyy-MM-dd'/>" required>
        <div id="startDate-error" class="error-message">Start date is required</div>
      </div>
      <div>
        <label for="endDate">End Date</label>
        <input type="date" id="endDate" name="endDate" value="<fmt:formatDate value='${offer.endDate}' pattern='yyyy-MM-dd'/>" required>
        <div id="endDate-error" class="error-message">End date is required</div>
      </div>
    </div>

    <div class="form-group">
      <label for="image">Offer Image</label>
      <input type="file" id="image" name="image" accept="image/*">
      <div class="current-image">
        <span>Current:</span>
        <c:choose>
          <c:when test="${not empty offer.image}">
            <img src="${pageContext.request.contextPath}/${offer.image}"
                 alt="${offer.offerTitle}"
                 onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
          </c:when>
          <c:otherwise>
            <span class="no-image">No image</span>
          </c:otherwise>
        </c:choose>
      </div>
    </div>

    <div class="actions">
      <button type="submit" class="btn btn-primary">Update Offer</button>
      <a href="${pageContext.request.contextPath}/offer" class="back-link">Cancel and return to list</a>
    </div>
  </form>
</div>
</body>
</html>