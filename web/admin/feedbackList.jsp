<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Feedback List</title>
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

    .back-link {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      color: var(--primary);
      text-decoration: none;
      font-weight: 500;
      margin-bottom: 2rem;
      transition: var(--transition);
    }

    .back-link:hover {
      text-decoration: underline;
    }

    .feedback-table {
      width: 100%;
      border-collapse: collapse;
      background-color: var(--card);
      box-shadow: var(--shadow);
      border-radius: var(--border-radius);
      overflow: hidden;
    }

    .feedback-table thead {
      background-color: #f1f3f9;
    }

    .feedback-table th {
      padding: 1rem;
      text-align: left;
      font-weight: 600;
      font-size: 0.875rem;
      color: var(--text-light);
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }

    .feedback-table td {
      padding: 1rem;
      border-top: 1px solid var(--border);
      font-size: 0.9375rem;
      vertical-align: middle;
    }

    .feedback-table tr:hover {
      background-color: #f8f9fe;
    }

    .status-toggle {
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }

    .status-badge {
      padding: 0.25rem 0.5rem;
      border-radius: 4px;
      font-size: 0.8125rem;
      font-weight: 500;
    }

    .status-active {
      background-color: rgba(76, 201, 240, 0.1);
      color: var(--success);
    }

    .status-inactive {
      background-color: rgba(239, 35, 60, 0.1);
      color: var(--danger);
    }

    .toggle-link {
      color: var(--primary);
      text-decoration: none;
      font-weight: 500;
      transition: var(--transition);
    }

    .toggle-link:hover {
      text-decoration: underline;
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

      .feedback-table {
        display: block;
        overflow-x: auto;
      }

      .actions {
        flex-direction: column;
        gap: 0.5rem;
      }

      .action-link {
        width: 100%;
        text-align: center;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <h1>Feedback Management</h1>
  <a href="${pageContext.request.contextPath}/admin/dashboard" class="back-link">
    ← Back to Admin Dashboard
  </a>

  <c:choose>
    <c:when test="${empty feedbackList}">
      <div class="empty-state">
        <p>No feedback submissions found.</p>
      </div>
    </c:when>
    <c:otherwise>
      <table class="feedback-table">
        <thead>
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Feedback</th>
          <th>Visibility</th>
          <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="feedback" items="${feedbackList}">
          <tr>
            <td>${feedback.id}</td>
            <td>${feedback.name}</td>
            <td>${feedback.feedback}</td>
            <td>
              <div class="status-toggle">
                  <span class="status-badge ${feedback.showOnFeedbackPage ? 'status-active' : 'status-inactive'}">
                      ${feedback.showOnFeedbackPage ? 'Visible' : 'Hidden'}
                  </span>
                <a href="${pageContext.request.contextPath}/feedback/toggle?id=${feedback.id}&show=${!feedback.showOnFeedbackPage}"
                   class="toggle-link">
                  (${feedback.showOnFeedbackPage ? 'Hide' : 'Show'})
                </a>
              </div>
            </td>
            <td>
              <div class="actions">
                <a href="${pageContext.request.contextPath}/feedback/edit?id=${feedback.id}"
                   class="action-link edit-link">
                  Edit
                </a>
                <a href="${pageContext.request.contextPath}/feedback/delete?id=${feedback.id}"
                   class="action-link delete-link"
                   onclick="return confirm('Are you sure you want to delete this feedback?')">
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