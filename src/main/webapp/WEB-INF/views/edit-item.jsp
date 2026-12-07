<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Report | Campus Lost & Found</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f7fb;
            color: #1e293b;
        }

        .navbar {
            background: #102a43;
            color: white;
            padding: 18px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .brand {
            font-size: 21px;
            font-weight: bold;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-size: 14px;
        }

        .navbar a:hover {
            color: #93c5fd;
        }

        .container {
            max-width: 700px;
            width: 90%;
            margin: 40px auto;
        }

        .form-card {
            background: white;
            padding: 32px;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.07);
        }

        h1 {
            color: #102a43;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #64748b;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #334155;
        }

        input, select, textarea {
            width: 100%;
            padding: 13px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            font-size: 15px;
            outline: none;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #2563eb;
        }

        textarea {
            min-height: 120px;
            resize: vertical;
        }

        .current-image {
            max-width: 220px;
            max-height: 180px;
            display: block;
            object-fit: contain;
            margin-top: 10px;
            border-radius: 8px;
        }

        .buttons {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        button, .cancel-btn {
            padding: 13px 22px;
            border: none;
            border-radius: 7px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
        }

        .save-btn {
            background: #2563eb;
            color: white;
            flex: 1;
        }

        .save-btn:hover {
            background: #1e40af;
        }

        .cancel-btn {
            background: #e2e8f0;
            color: #334155;
        }

        .cancel-btn:hover {
            background: #cbd5e1;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #64748b;
        }

        @media (max-width: 600px) {
            .form-card {
                padding: 22px;
            }

            .navbar {
                flex-direction: column;
                align-items: flex-start;
            }

            .navbar a {
                margin-left: 0;
                margin-right: 15px;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">

    <div class="brand">
        Campus Lost & Found
    </div>

    <div>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/my-reports">My Reports</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>

</nav>

<main class="container">

    <div class="form-card">

        <h1>Edit Your Report</h1>

        <p class="subtitle">
            Update the details of your lost or found item.
        </p>

        <form action="${pageContext.request.contextPath}/items/update"
              method="post">

            <input type="hidden"
                   name="itemId"
                   value="${item.id}">

            <div class="form-group">

                <label for="title">Item Name</label>

                <input type="text"
                       id="title"
                       name="title"
                       value="<c:out value='${item.title}'/>"
                       maxlength="150"
                       required>

            </div>

            <div class="form-group">

                <label for="itemType">Item Type</label>

                <select id="itemType" name="itemType" required>

                    <option value="LOST"
                        ${item.itemType == 'LOST' ? 'selected' : ''}>
                        Lost Item
                    </option>

                    <option value="FOUND"
                        ${item.itemType == 'FOUND' ? 'selected' : ''}>
                        Found Item
                    </option>

                </select>

            </div>

            <div class="form-group">

                <label for="category">Category</label>

                <select id="category" name="category" required>

                    <option value="">Select Category</option>

                    <option value="Electronics"
                        ${item.category == 'Electronics' ? 'selected' : ''}>
                        Electronics
                    </option>

                    <option value="Books"
                        ${item.category == 'Books' ? 'selected' : ''}>
                        Books
                    </option>

                    <option value="Accessories"
                        ${item.category == 'Accessories' ? 'selected' : ''}>
                        Accessories
                    </option>

                    <option value="Documents"
                        ${item.category == 'Documents' ? 'selected' : ''}>
                        Documents
                    </option>

                    <option value="Clothing"
                        ${item.category == 'Clothing' ? 'selected' : ''}>
                        Clothing
                    </option>

                    <option value="Others"
                        ${item.category == 'Others' ? 'selected' : ''}>
                        Others
                    </option>

                </select>

            </div>

            <div class="form-group">

                <label for="location">Campus Location</label>

                <input type="text"
                       id="location"
                       name="location"
                       value="<c:out value='${item.location}'/>"
                       maxlength="255"
                       required>

            </div>

            <div class="form-group">

                <label for="description">Description</label>

                <textarea id="description"
                          name="description"
                          maxlength="2000"
                          required><c:out value="${item.description}"/></textarea>

            </div>

            <c:if test="${not empty item.imagePath}">

                <div class="form-group">

                    <label>Current Item Image</label>

                    <img class="current-image"
                         src="${pageContext.request.contextPath}/uploads/${item.imagePath}"
                         alt="Current item image">

                </div>

            </c:if>

            <div class="buttons">

                <button type="submit" class="save-btn">
                    Save Changes
                </button>

                <a href="${pageContext.request.contextPath}/my-reports"
                   class="cancel-btn">
                    Cancel
                </a>

            </div>

        </form>

    </div>

</main>

<footer>
    Campus Lost & Found Portal | Helping our campus community
</footer>

</body>
</html>
