<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head>
  <title>Special Offers | Cinema</title>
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
      --border-radius: 12px;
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
      margin: 0 auto;
      line-height: 1.7;
    }

    .offer-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 2rem;
      margin: 3rem 0;
    }

    .offer-card {
      background: white;
      border-radius: var(--border-radius);
      overflow: hidden;
      box-shadow: var(--box-shadow);
      transition: var(--transition);
      display: flex;
      flex-direction: column;
    }

    .offer-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
    }

    .offer-image-container {
      height: 250px;
      overflow: hidden;
      position: relative;
    }

    .offer-image {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: var(--transition);
    }

    .offer-card:hover .offer-image {
      transform: scale(1.05);
    }

    .offer-badge {
      position: absolute;
      top: 1rem;
      right: 1rem;
      background-color: var(--accent);
      color: white;
      padding: 0.25rem 0.75rem;
      border-radius: 1rem;
      font-size: 0.8rem;
      font-weight: 600;
    }

    .offer-content {
      padding: 1.5rem;
      flex-grow: 1;
      display: flex;
      flex-direction: column;
    }

    .offer-title {
      font-size: 1.2rem;
      font-weight: 600;
      margin-bottom: 0.75rem;
      color: var(--dark);
    }

    .offer-description {
      font-size: 0.95rem;
      color: var(--gray);
      margin-bottom: 1.5rem;
      flex-grow: 1;
    }

    .offer-meta {
      display: flex;
      justify-content: space-between;
      font-size: 0.85rem;
      color: var(--gray);
      margin-top: auto;
    }

    .offer-discount {
      font-weight: 600;
      color: var(--accent);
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

    .back-btn {
      display: inline-flex;
      align-items: center;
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

    .back-btn:hover {
      background-color: var(--primary-dark);
      transform: translateY(-2px);
    }

    @media (max-width: 768px) {
      .offer-grid {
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

      .offer-grid {
        grid-template-columns: 1fr;
      }

      .offer-image-container {
        height: 160px;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="page-header">
    <h1 class="page-title">Exclusive Cinema Offers</h1>
    <p class="page-subtitle">Enjoy premium movie experiences at special prices. From weekday discounts to family packages, we have deals to make every visit memorable. Book now and save!</p>

  </div>

  <c:choose>
    <c:when test="${empty offerList}">
      <div class="empty-state">
        <h3>No Current Offers</h3>
        <p>Check back soon for exciting promotions.</p>
      </div>
    </c:when>
    <c:otherwise>
      <div class="offer-grid">
        <c:forEach var="offer" items="${offerList}">
          <div class="offer-card">
            <div class="offer-image-container">
              <c:choose>
                <c:when test="${not empty offer.image}">
                  <img src="${pageContext.request.contextPath}/${offer.image}"
                       alt="${offer.offerTitle}"
                       class="offer-image"
                       onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
                </c:when>
                <c:otherwise>
                  <img src="${pageContext.request.contextPath}/images/placeholder.jpg"
                       alt="No Image"
                       class="offer-image">
                </c:otherwise>
              </c:choose>
              <span class="offer-badge">Special Offer</span>
            </div>
            <div class="offer-content">
              <h3 class="offer-title">${offer.offerTitle}</h3>
              <p class="offer-description">${offer.offerDescription}</p>
              <div class="offer-meta">
                <span class="offer-discount">${offer.discountValue}</span>
                <span><fmt:formatDate value="${offer.endDate}" pattern="MMM d"/></span>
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