<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Upcoming Movie</title>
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
        input[type="number"],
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
        input[type="number"]:focus,
        textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 2px rgba(67, 97, 238, 0.1);
        }

        textarea {
            min-height: 120px;
            resize: vertical;
        }

        .price-input {
            position: relative;
        }

        .price-input::before {
            content: '$';
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-light);
            font-size: 0.9375rem;
        }

        .price-input input {
            padding-left: 1.8rem;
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
            const name = document.getElementById('name').value;
            const releaseDate = document.getElementById('releaseDate').value;
            const description = document.getElementById('description').value;
            const estimatedPrice = document.getElementById('estimatedPrice').value;
            const poster = document.getElementById('poster').value;

            // Reset error messages
            document.querySelectorAll('.error-message').forEach(el => el.style.display = 'none');

            if (!name) {
                document.getElementById('name-error').style.display = 'block';
                isValid = false;
            }

            if (!releaseDate) {
                document.getElementById('releaseDate-error').style.display = 'block';
                isValid = false;
            }

            if (!description) {
                document.getElementById('description-error').style.display = 'block';
                isValid = false;
            }

            if (!estimatedPrice || estimatedPrice < 0) {
                document.getElementById('estimatedPrice-error').style.display = 'block';
                isValid = false;
            }

            if (!poster) {
                document.getElementById('poster-error').style.display = 'block';
                isValid = false;
            }

            return isValid;
        }
    </script>
</head>
<body>
<div class="container">
    <h1>Add Upcoming Movie</h1>
    <form action="${pageContext.request.contextPath}/upcoming-movie/add" method="post" enctype="multipart/form-data" onsubmit="return validateForm()">
        <div class="form-group">
            <label for="name">Movie Name</label>
            <input type="text" id="name" name="name" required>
            <div id="name-error" class="error-message">Movie name is required</div>
        </div>

        <div class="form-group">
            <label for="releaseDate">Release Date</label>
            <input type="date" id="releaseDate" name="releaseDate" required>
            <div id="releaseDate-error" class="error-message">Release date is required</div>
        </div>

        <div class="form-group">
            <label for="description">Description</label>
            <textarea id="description" name="description" required></textarea>
            <div id="description-error" class="error-message">Description is required</div>
        </div>

        <div class="form-group price-input">
            <label for="estimatedPrice">Estimated Price</label>
            <input type="number" id="estimatedPrice" name="estimatedPrice" step="0.01" required min="0">
            <div id="estimatedPrice-error" class="error-message">Valid price is required</div>
        </div>

        <div class="form-group">
            <label for="poster">Poster Image</label>
            <input type="file" id="poster" name="poster" accept="image/*" required>
            <div id="poster-error" class="error-message">Poster image is required</div>
        </div>

        <div class="actions">
            <button type="submit" class="btn btn-primary">Add Movie</button>
            <a href="${pageContext.request.contextPath}/upcoming-movie" class="back-link">Cancel and return to list</a>
        </div>
    </form>
</div>
</body>
</html>