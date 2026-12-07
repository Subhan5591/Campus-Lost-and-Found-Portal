<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Reports | Campus Lost & Found</title>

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
            width: 90%;
            max-width: 1150px;
            margin: 40px auto;
        }

        .heading {
            margin-bottom: 25px;
        }

        .heading h1 {
            color: #102a43;
            font-size: 30px;
            margin-bottom: 8px;
        }

        .heading p {
            color: #64748b;
        }

        .count {
            display: inline-block;
            background: #dbeafe;
            color: #1d4ed8;
            padding: 8px 14px;
            border-radius: 20px;
            margin-top: 15px;
            font-size: 14px;
            font-weight: bold;
        }

        .message {
            padding: 14px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-weight: bold;
        }

        .success {
            background: #dcfce7;
            color: #166534;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
        }

        .reports-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 22px;
        }

        .report-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.07);
            transition: transform 0.2s;
        }

        .report-card:hover {
            transform: translateY(-4px);
        }

        .report-image {
            width: 100%;
            height: 190px;
            object-fit: cover;
            background: #e2e8f0;
        }

        .no-image {
            height: 190px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #e2e8f0;
            color: #64748b;
        }

        .report-content {
            padding: 20px;
        }

        .report-content h3 {
            color: #102a43;
            margin-bottom: 12px;
            font-size: 20px;
            overflow-wrap: anywhere;
        }

        .tag {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            margin-bottom: 12px;
            margin-right: 5px;
        }

        .lost {
            background: #fee2e2;
            color: #b91c1c;
        }

        .found {
            background: #dcfce7;
            color: #15803d;
        }

        .status {
            background: #e0e7ff;
            color: #3730a3;
        }

        .open-status {
            background: #fef3c7;
            color: #92400e;
        }

        .resolved-status {
            background: #dcfce7;
            color: #166534;
        }

        .report-content p {
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 8px;
            overflow-wrap: anywhere;
        }

        .status-section {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 13px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .status-section label {
            display: block;
            font-size: 13px;
            font-weight: bold;
            color: #334155;
            margin-bottom: 8px;
        }

        .status-section select {
            width: 100%;
            padding: 10px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            background: white;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .status-btn {
            width: 100%;
            padding: 10px;
            background: #0f766e;
            color: white;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }

        .status-btn:hover {
            background: #115e59;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
            margin-top: 18px;
        }

        .action-buttons form {
            flex: 1;
        }

        .edit-btn,
        .delete-btn {
            display: block;
            width: 100%;
            padding: 11px;
            border: none;
            border-radius: 7px;
            color: white;
            text-align: center;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }

        .edit-btn {
            background: #2563eb;
        }

        .edit-btn:hover {
            background: #1e40af;
        }

        .delete-btn {
            background: #dc2626;
        }

        .delete-btn:hover {
            background: #991b1b;
        }

        .empty {
            background: white;
            padding: 50px 20px;
            text-align: center;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .empty h2 {
            color: #102a43;
            margin-bottom: 12px;
        }

        .empty p {
            color: #64748b;
            margin-bottom: 20px;
        }

        .btn {
            display: inline-block;
            background: #1d4ed8;
            color: white;
            padding: 11px 20px;
            border-radius: 7px;
            text-decoration: none;
            margin: 5px;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #64748b;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .navbar {
                flex-direction: column;
                align-items: flex-start;
            }

            .navbar a {
                margin-left: 0;
                margin-right: 15px;
            }

            .heading h1 {
                font-size: 25px;
            }

            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">
    <div class="brand">Campus Lost & Found</div>

    <div>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/report-lost">Report Lost</a>
        <a href="${pageContext.request.contextPath}/report-found">Report Found</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</nav>

<main class="container">

    <div class="heading">
        <h1>My Reports</h1>
        <p>Manage and view the items you have reported.</p>

        <span class="count">
            Total Reports:
            <c:out value="${myReports.size()}"/>
        </span>
    </div>

    <c:if test="${not empty successMessage}">
        <div class="message success">
            <c:out value="${successMessage}"/>
        </div>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <div class="message error">
            <c:out value="${errorMessage}"/>
        </div>
    </c:if>

    <c:choose>

        <c:when test="${empty myReports}">
            <div class="empty">
                <h2>No Reports Found</h2>
                <p>You have not reported any lost or found items yet.</p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/report-lost">
                    Report Lost Item
                </a>

                <a class="btn"
                   href="${pageContext.request.contextPath}/report-found">
                    Report Found Item
                </a>
            </div>
        </c:when>

        <c:otherwise>
            <div class="reports-grid">

                <c:forEach var="item" items="${myReports}">

                    <div class="report-card">

                        <c:choose>
                            <c:when test="${not empty item.imagePath}">
                                <img class="report-image"
                                     src="${pageContext.request.contextPath}/uploads/${item.imagePath}"
                                     alt="Item image">
                            </c:when>

                            <c:otherwise>
                                <div class="no-image">
                                    No Image Available
                                </div>
                            </c:otherwise>
                        </c:choose>

                        <div class="report-content">

                            <h3>
                                <c:out value="${item.title}"/>
                            </h3>

                            <c:choose>
                                <c:when test="${item.itemType == 'LOST'}">
                                    <span class="tag lost">LOST ITEM</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="tag found">FOUND ITEM</span>
                                </c:otherwise>
                            </c:choose>

                            <c:choose>
                                <c:when test="${item.status == 'RESOLVED'}">
                                    <span class="tag resolved-status">RESOLVED</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="tag open-status">OPEN</span>
                                </c:otherwise>
                            </c:choose>

                            <p>
                                <strong>Category:</strong>
                                <c:out value="${item.category}"/>
                            </p>

                            <p>
                                <strong>Location:</strong>
                                <c:out value="${item.location}"/>
                            </p>

                            <p>
                                <strong>Description:</strong>
                                <c:out value="${item.description}"/>
                            </p>

                            <p>
                                <strong>Report ID:</strong>
                                <c:out value="${item.id}"/>
                            </p>

                            <div class="status-section">

                                <form action="${pageContext.request.contextPath}/items/status"
                                      method="post"
                                      onsubmit="return confirm('Are you sure you want to change this report status?');">

                                    <input type="hidden"
                                           name="itemId"
                                           value="${item.id}">

                                    <label for="status-${item.id}">
                                        Change Report Status
                                    </label>

                                    <select name="status"
                                            id="status-${item.id}"
                                            required>

                                        <option value="OPEN"
                                            <c:if test="${item.status == 'OPEN'}">selected</c:if>>
                                            OPEN - Still Missing / Unclaimed
                                        </option>

                                        <option value="RESOLVED"
                                            <c:if test="${item.status == 'RESOLVED'}">selected</c:if>>
                                            RESOLVED - Returned / Claimed
                                        </option>

                                    </select>

                                    <button type="submit" class="status-btn">
                                        Update Status
                                    </button>

                                </form>

                            </div>

                            <div class="action-buttons">

                                <a class="edit-btn"
                                   href="${pageContext.request.contextPath}/items/edit/${item.id}">
                                    Edit
                                </a>

                                <form
                                        action="${pageContext.request.contextPath}/items/delete"
                                        method="post"
                                        onsubmit="return confirm('Are you sure you want to delete this report?');">

                                    <input type="hidden"
                                           name="itemId"
                                           value="${item.id}">

                                    <button type="submit" class="delete-btn">
                                        Delete
                                    </button>

                                </form>

                            </div>

                        </div>
                    </div>

                </c:forEach>

            </div>
        </c:otherwise>

    </c:choose>

</main>

<footer>
    Campus Lost & Found Portal | Helping our campus community
</footer>

</body>
</html>
