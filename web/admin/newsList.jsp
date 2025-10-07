<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>News List</title>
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

        .news-table {
            width: 100%;
            border-collapse: collapse;
            background-color: var(--card);
            box-shadow: var(--shadow);
            border-radius: var(--border-radius);
            overflow: hidden;
        }

        .news-table thead {
            background-color: #f1f3f9;
        }

        .news-table th {
            padding: 1rem;
            text-align: left;
            font-weight: 600;
            font-size: 0.875rem;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .news-table td {
            padding: 1rem;
            border-top: 1px solid var(--border);
            font-size: 0.9375rem;
            vertical-align: middle;
        }

        .news-table tr:hover {
            background-color: #f8f9fe;
        }

        .news-image {
            width: 100px;
            height: 70px;
            object-fit: cover;
            border-radius: 4px;
            border: 1px solid var(--border);
        }

        .news-description {
            max-width: 400px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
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

            .news-table {
                display: block;
                overflow-x: auto;
            }

            .news-description {
                max-width: 200px;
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
    <header>
        <h1>News Management</h1>
        <div class="page-actions">
            <a href="${pageContext.request.contextPath}/news/add" class="btn btn-primary">
                + Add New News
            </a>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline">
                Back to Dashboard
            </a>
        </div>
    </header>

    <c:choose>
        <c:when test="${empty newsList}">
            <div class="empty-state">
                <p>No news found. Add your first news item.</p>
            </div>
        </c:when>
        <c:otherwise>
            <table class="news-table">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Topic</th>
                    <th>Image</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="news" items="${newsList}">
                    <tr>
                        <td>${news.id}</td>
                        <td>${news.topic}</td>
                        <td>
                            <img src="${pageContext.request.contextPath}/${not empty news.image ? news.image : 'images/placeholder.jpg'}"
                                 alt="${news.topic}"
                                 class="news-image"
                                 onerror="this.src='${pageContext.request.contextPath}/images/placeholder.jpg'">
                        </td>
                        <td class="news-description" title="${news.description}">${news.description}</td>
                        <td>
                            <div class="actions">
                                <a href="${pageContext.request.contextPath}/news/edit?id=${news.id}"
                                   class="action-link edit-link">
                                    Edit
                                </a>
                                <a href="${pageContext.request.contextPath}/news/delete?id=${news.id}"
                                   class="action-link delete-link"
                                   onclick="return confirm('Are you sure you want to delete this news item?')">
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