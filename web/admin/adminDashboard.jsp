<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Admin Dashboard</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <style>
    :root {
      --primary: #4361ee;
      --primary-dark: #3a56d4;
      --danger: #ef233c;
      --success: #4cc9f0;
      --warning: #f8961e;
      --info: #4895ef;
      --text: #2b2d42;
      --text-light: #8d99ae;
      --background: #f8f9fa;
      --card: #ffffff;
      --border: #e9ecef;
      --border-radius: 12px;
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
      padding: 0;
      margin: 0;
      min-height: 100vh;
    }

    .container {
      max-width: 1200px;
      margin: 0 auto;
      padding: 2rem;
    }

    header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 2rem;
      padding-bottom: 1rem;
      border-bottom: 1px solid var(--border);
    }

    h1 {
      font-size: 1.75rem;
      font-weight: 600;
      color: var(--text);
    }

    .logout-btn {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      padding: 0.5rem 1rem;
      border-radius: var(--border-radius);
      background-color: var(--danger);
      color: white;
      text-decoration: none;
      font-weight: 500;
      transition: var(--transition);
    }

    .logout-btn:hover {
      background-color: #d90429;
      transform: translateY(-1px);
    }

    .dashboard-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 1.5rem;
    }

    .dashboard-card {
      background-color: var(--card);
      border-radius: var(--border-radius);
      padding: 1.5rem;
      box-shadow: var(--shadow);
      border: 1px solid var(--border);
      transition: var(--transition);
      display: flex;
      flex-direction: column;
    }

    .dashboard-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
    }

    .card-header {
      display: flex;
      align-items: center;
      margin-bottom: 1rem;
    }

    .card-icon {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-right: 1rem;
      font-size: 1.25rem;
    }

    .movies-icon { background-color: rgba(67, 97, 238, 0.1); color: var(--primary); }
    .bookings-icon { background-color: rgba(76, 201, 240, 0.1); color: var(--success); }
    .upcoming-icon { background-color: rgba(248, 150, 30, 0.1); color: var(--warning); }
    .news-icon { background-color: rgba(72, 149, 239, 0.1); color: var(--info); }
    .feedback-icon { background-color: rgba(239, 35, 60, 0.1); color: var(--danger); }
    .offers-icon { background-color: rgba(156, 102, 215, 0.1); color: #9c66d7; }

    .card-title {
      font-weight: 600;
      font-size: 1.125rem;
      margin: 0;
    }

    .card-description {
      color: var(--text-light);
      font-size: 0.875rem;
      margin-bottom: 1.5rem;
      flex-grow: 1;
    }

    .card-link {
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      padding: 0.5rem 1rem;
      border-radius: var(--border-radius);
      background-color: var(--primary);
      color: white;
      text-decoration: none;
      font-weight: 500;
      font-size: 0.875rem;
      transition: var(--transition);
      margin-top: auto;
      width: fit-content;
    }

    .card-link:hover {
      background-color: var(--primary-dark);
      transform: translateY(-1px);
    }

    .card-link i {
      font-size: 0.75rem;
    }

    @media (max-width: 768px) {
      .container {
        padding: 1.5rem;
      }

      .dashboard-grid {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <header>
    <h1>Admin Dashboard</h1>
    <a href="${pageContext.request.contextPath}/login" class="logout-btn">
      <i class="fas fa-sign-out-alt"></i> Logout
    </a>
  </header>

  <div class="dashboard-grid">
    <div class="dashboard-card">
      <div class="card-header">
        <div class="card-icon movies-icon">
          <i class="fas fa-film"></i>
        </div>
        <h2 class="card-title">Movies</h2>
      </div>
      <p class="card-description">Manage current movie listings, showtimes, and availability.</p>
      <a href="${pageContext.request.contextPath}/movie" class="card-link">
        Manage <i class="fas fa-arrow-right"></i>
      </a>
    </div>

    <div class="dashboard-card">
      <div class="card-header">
        <div class="card-icon bookings-icon">
          <i class="fas fa-ticket-alt"></i>
        </div>
        <h2 class="card-title">Bookings</h2>
      </div>
      <p class="card-description">View and manage customer bookings and reservations.</p>
      <a href="${pageContext.request.contextPath}/booking/admin" class="card-link">
        Manage <i class="fas fa-arrow-right"></i>
      </a>
    </div>

    <div class="dashboard-card">
      <div class="card-header">
        <div class="card-icon upcoming-icon">
          <i class="fas fa-calendar-plus"></i>
        </div>
        <h2 class="card-title">Upcoming Movies</h2>
      </div>
      <p class="card-description">Add and manage upcoming movie releases and promotions.</p>
      <a href="${pageContext.request.contextPath}/upcoming-movie" class="card-link">
        Manage <i class="fas fa-arrow-right"></i>
      </a>
    </div>

    <div class="dashboard-card">
      <div class="card-header">
        <div class="card-icon news-icon">
          <i class="fas fa-newspaper"></i>
        </div>
        <h2 class="card-title">News</h2>
      </div>
      <p class="card-description">Publish and manage news articles and announcements.</p>
      <a href="${pageContext.request.contextPath}/news" class="card-link">
        Manage <i class="fas fa-arrow-right"></i>
      </a>
    </div>

    <div class="dashboard-card">
      <div class="card-header">
        <div class="card-icon feedback-icon">
          <i class="fas fa-comment-alt"></i>
        </div>
        <h2 class="card-title">Feedback</h2>
      </div>
      <p class="card-description">View and respond to customer feedback and reviews.</p>
      <a href="${pageContext.request.contextPath}/feedback" class="card-link">
        Manage <i class="fas fa-arrow-right"></i>
      </a>
    </div>

    <div class="dashboard-card">
      <div class="card-header">
        <div class="card-icon offers-icon">
          <i class="fas fa-percentage"></i>
        </div>
        <h2 class="card-title">Offers</h2>
      </div>
      <p class="card-description">Create and manage special offers and discounts.</p>
      <a href="${pageContext.request.contextPath}/offer" class="card-link">
        Manage <i class="fas fa-arrow-right"></i>
      </a>
    </div>
  </div>
</div>
</body>
</html>