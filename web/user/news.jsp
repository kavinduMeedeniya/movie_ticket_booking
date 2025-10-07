<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>Cinema News | Latest Updates</title>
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
      max-width: 1200px;
      margin: 3rem auto;
      padding: 0 2rem;
    }

    .page-header {
      text-align: center;
      margin-bottom: 3rem;
    }

    .page-title {
      font-size: 2.2rem;
      font-weight: 600;
      color: var(--dark);
      margin-bottom: 1rem;
    }

    .page-subtitle {
      font-size: 1.1rem;
      color: var(--gray);
      max-width: 800px;
      margin: 0 auto 2rem;
    }

    .news-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 2rem;
      margin: 3rem 0;
    }

    .news-card {
      background: white;
      border-radius: var(--border-radius);
      overflow: hidden;
      box-shadow: var(--box-shadow);
      transition: var(--transition);
      display: flex;
      flex-direction: column;
    }

    .news-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
    }

    .news-image-container {
      height: 400px;
      overflow: hidden;
    }

    .news-image {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: var(--transition);
    }

    .news-card:hover .news-image {
      transform: scale(1.05);
    }

    .news-content {
      padding: 1.5rem;
      flex-grow: 1;
      display: flex;
      flex-direction: column;
    }

    .news-title {
      font-size: 1.2rem;
      font-weight: 600;
      margin-bottom: 0.75rem;
      color: var(--dark);
    }

    .news-description {
      font-size: 0.95rem;
      color: var(--gray);
      margin-bottom: 1.5rem;
      flex-grow: 1;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 0.5rem;
      padding: 0.75rem 1.5rem;
      background-color: var(--primary);
      color: white;
      text-decoration: none;
      border-radius: var(--border-radius);
      font-weight: 500;
      transition: var(--transition);
      margin-top: 2rem;
    }

    .btn:hover {
      background-color: var(--primary-dark);
      transform: translateY(-2px);
    }

    .btn i {
      font-size: 0.9rem;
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
      .news-grid {
        grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
        gap: 1.5rem;
      }

      .page-title {
        font-size: 1.8rem;
      }

      .page-subtitle {
        font-size: 1rem;
      }
    }

    @media (max-width: 480px) {
      .container {
        padding: 0 1.5rem;
      }

      .news-grid {
        grid-template-columns: 1fr;
      }

      .news-image-container {
        height: 180px;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="page-header">
    <h1 class="page-title">Cinema News & Updates</h1>
    <p class="page-subtitle">Stay updated with the latest buzz from the world of cinema. From exciting new movie announcements to behind-the-scenes exclusives, we bring you all the trending stories.</p>

  </div>

  <c:choose>
    <c:when test="${empty newsList}">
      <div class="empty-state">
        <h3>No News Available</h3>
        <p>Check back later for the latest updates.</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="news-grid">
        <c:forEach var="news" items="${newsList}">
          <div class="news-card">
            <div class="news-image-container">
              <c:choose>
                <c:when test="${not empty news.image}">
                  <img src="${pageContext.request.contextPath}/${news.image}"
                       alt="${news.topic}"
                       class="news-image"
                       onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
                </c:when>
                <c:otherwise>
                  <img src="${pageContext.request.contextPath}/images/placeholder.jpg"
                       alt="No Image"
                       class="news-image">
                </c:otherwise>
              </c:choose>
            </div>
            <div class="news-content">
              <h3 class="news-title">${news.topic}</h3>
              <p class="news-description">${news.description}</p>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>