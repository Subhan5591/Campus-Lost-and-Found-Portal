
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Campus Lost & Found Portal</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f7fc;
            color: #1e293b;
        }

        /* Navigation */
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
            font-size: 22px;
            font-weight: bold;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 22px;
            flex-wrap: wrap;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .nav-links a:hover {
            color: #93c5fd;
        }

        .welcome {
            color: #bfdbfe;
            font-size: 14px;
        }

        /* Hero */
        .hero {
            background: linear-gradient(120deg, #102a43, #1d4ed8);
            color: white;
            padding: 75px 7%;
            text-align: center;
        }

        .hero .eyebrow {
            color: #bfdbfe;
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 2px;
            margin-bottom: 18px;
        }

        .hero h1 {
            font-size: 42px;
            margin-bottom: 18px;
            line-height: 1.2;
        }

        .hero p {
            color: #dbeafe;
            font-size: 17px;
            line-height: 1.7;
            max-width: 650px;
            margin: 0 auto 28px;
        }

        .hero-buttons {
            display: flex;
            justify-content: center;
            gap: 14px;
            flex-wrap: wrap;
        }

        .hero-btn {
            display: inline-block;
            padding: 14px 25px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.2s;
        }

        .lost-btn {
            background: white;
            color: #1d4ed8;
        }

        .found-btn {
            background: #16a34a;
            color: white;
        }

        .hero-btn:hover {
            transform: translateY(-2px);
            opacity: 0.92;
        }

        /* Main container */
        .container {
            width: 90%;
            max-width: 1150px;
            margin: 40px auto;
        }

        .section-heading {
            color: #102a43;
            font-size: 25px;
            margin-bottom: 8px;
        }

        .section-subtitle {
            color: #64748b;
            margin-bottom: 22px;
            font-size: 14px;
        }

        /* Statistics */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 45px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(15, 23, 42, 0.05);
            border: 1px solid #e2e8f0;
        }

        .stat-label {
            color: #64748b;
            font-size: 14px;
            font-weight: bold;
            margin-bottom: 12px;
        }

        .stat-number {
            font-size: 34px;
            font-weight: bold;
            color: #102a43;
        }

        .stat-lost {
            border-left: 5px solid #ef4444;
        }

        .stat-found {
            border-left: 5px solid #16a34a;
        }

        .stat-resolved {
            border-left: 5px solid #2563eb;
        }

        /* Success and error messages */
        .message {
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 22px;
            font-weight: bold;
        }

        .success-message {
            background: #dcfce7;
            color: #166534;
        }

        .error-message {
            background: #fee2e2;
            color: #991b1b;
        }

        /* Search */
        .search-section {
            background: white;
            padding: 28px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 15px rgba(15, 23, 42, 0.05);
            margin-bottom: 45px;
        }

        .search-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 18px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            font-size: 14px;
            color: #334155;
            margin-bottom: 8px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 13px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            font-size: 14px;
            background: white;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #2563eb;
        }

        .search-actions {
            display: flex;
            gap: 12px;
            margin-top: 22px;
            flex-wrap: wrap;
        }

        .search-btn,
        .reset-btn {
            padding: 13px 25px;
            border: none;
            border-radius: 7px;
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }

        .search-btn {
            background: #2563eb;
        }

        .reset-btn {
            background: #64748b;
        }

        /* Report cards */
        .items-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 22px;
        }

        .item-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 15px rgba(15, 23, 42, 0.05);
            transition: transform 0.2s;
        }

        .item-card:hover {
            transform: translateY(-4px);
        }

        .item-image {
            width: 100%;
            height: 210px;
            object-fit: cover;
            background: #e2e8f0;
        }

        .no-image {
            height: 210px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #e2e8f0;
            color: #64748b;
        }

        .item-content {
            padding: 20px;
        }

        .item-content h3 {
            color: #102a43;
            font-size: 19px;
            margin-bottom: 12px;
            overflow-wrap: anywhere;
        }

        .tag {
            display: inline-block;
            padding: 6px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
            margin-bottom: 12px;
            margin-right: 5px;
        }

        .lost-tag {
            background: #fee2e2;
            color: #b91c1c;
        }

        .found-tag {
            background: #dcfce7;
            color: #15803d;
        }

        .open-tag {
            background: #fef3c7;
            color: #92400e;
        }

        .resolved-tag {
            background: #dbeafe;
            color: #1d4ed8;
        }

        .item-content p {
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 8px;
            overflow-wrap: anywhere;
        }

        .empty {
            background: white;
            padding: 35px 20px;
            text-align: center;
            border-radius: 12px;
            color: #64748b;
            border: 1px solid #e2e8f0;
        }

        /* Footer */
        footer {
            background: #102a43;
            color: #cbd5e1;
            text-align: center;
            padding: 25px;
            margin-top: 55px;
            font-size: 13px;
        }

        /* Responsive */
        @media (max-width: 700px) {
            .navbar {
                padding: 18px 5%;
            }

            .nav-links {
                gap: 13px;
            }

            .hero {
                padding: 55px 6%;
            }

            .hero h1 {
                font-size: 30px;
            }

            .hero p {
                font-size: 15px;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .search-grid {
                grid-template-columns: 1fr;
            }

            .search-actions {
                flex-direction: column;
            }

            .search-btn,
            .reset-btn {
                text-align: center;
            }
        }
    </style>
</head>

<body>

<!-- Navigation -->
<nav class="navbar">

    <div class="brand">
        Campus Lost & Found
    </div>

    <div class="nav-links">

        <% if (session.getAttribute("loggedInUser") != null) { %>

            <span class="welcome">
                Welcome,
                <c:out value="${sessionScope.loggedInUserName}"/>
            </span>

            <a href="${pageContext.request.contextPath}/my-reports">
                My Reports
            </a>

            <a href="${pageContext.request.contextPath}/logout">
                Logout
            </a>

        <% } else { %>

            <a href="${pageContext.request.contextPath}/login">
                Login
            </a>

            <a href="${pageContext.request.contextPath}/register">
                Register
            </a>

        <% } %>

    </div>
</nav>

<!-- Hero section -->
<section class="hero">

    <div class="eyebrow">
        CAMPUS COMMUNITY PORTAL
    </div>

    <h1>Lost Something on Campus?</h1>

    <p>
        Don't worry! Report lost belongings, find reported items
        and help your campus community reunite with their belongings.
    </p>

    <div class="hero-buttons">

        <a class="hero-btn lost-btn"
           href="${pageContext.request.contextPath}/report-lost">
            + Report Lost Item
        </a>

        <a class="hero-btn found-btn"
           href="${pageContext.request.contextPath}/report-found">
            + Report Found Item
        </a>

    </div>

</section>

<main class="container">

    <!-- Messages -->
    <c:if test="${not empty successMessage}">
        <div class="message success-message">
            <c:out value="${successMessage}"/>
        </div>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <div class="message error-message">
            <c:out value="${errorMessage}"/>
        </div>
    </c:if>

    <!-- Dashboard statistics -->
    <section>

        <h2 class="section-heading">Portal Overview</h2>

        <p class="section-subtitle">
            Current lost, found and resolved item statistics.
        </p>

        <div class="stats-grid">

            <div class="stat-card stat-lost">
                <div class="stat-label">TOTAL LOST ITEMS</div>
                <div class="stat-number">
                    <c:out value="${totalLost}"/>
                </div>
            </div>

            <div class="stat-card stat-found">
                <div class="stat-label">TOTAL FOUND ITEMS</div>
                <div class="stat-number">
                    <c:out value="${totalFound}"/>
                </div>
            </div>

            <div class="stat-card stat-resolved">
                <div class="stat-label">RESOLVED ITEMS</div>
                <div class="stat-number">
                    <c:out value="${totalResolved}"/>
                </div>
            </div>

        </div>

    </section>

    <!-- Search and filter -->
    <section class="search-section">

        <h2 class="section-heading">Find an Item</h2>

        <p class="section-subtitle">
            Search using an item name, type, category or campus location.
        </p>

        <form action="${pageContext.request.contextPath}/search"
              method="get">

            <div class="search-grid">

                <div class="form-group">
                    <label>Search Item</label>

                    <input type="text"
                           name="keyword"
                           placeholder="Enter item name or description"
                           value="<c:out value='${keyword}'/>">
                </div>

                <div class="form-group">
                    <label>Item Type</label>

                    <select name="itemType">

                        <option value="">All Items</option>

                        <option value="LOST"
                            <c:if test="${selectedType == 'LOST'}">selected</c:if>>
                            Lost Items
                        </option>

                        <option value="FOUND"
                            <c:if test="${selectedType == 'FOUND'}">selected</c:if>>
                            Found Items
                        </option>

                    </select>
                </div>

                <div class="form-group">
                    <label>Category</label>

                    <select name="category">

                        <option value="">All Categories</option>

                        <option value="Electronics"
                            <c:if test="${selectedCategory == 'Electronics'}">selected</c:if>>
                            Electronics
                        </option>

                        <option value="Books"
                            <c:if test="${selectedCategory == 'Books'}">selected</c:if>>
                            Books
                        </option>

                        <option value="Accessories"
                            <c:if test="${selectedCategory == 'Accessories'}">selected</c:if>>
                            Accessories
                        </option>

                        <option value="Documents"
                            <c:if test="${selectedCategory == 'Documents'}">selected</c:if>>
                            Documents
                        </option>

                        <option value="Clothing"
                            <c:if test="${selectedCategory == 'Clothing'}">selected</c:if>>
                            Clothing
                        </option>

                        <option value="Other"
                            <c:if test="${selectedCategory == 'Other'}">selected</c:if>>
                            Other
                        </option>

                        <option value="Others"
                            <c:if test="${selectedCategory == 'Others'}">selected</c:if>>
                            Others
                        </option>

                    </select>
                </div>

                <div class="form-group">
                    <label>Campus Location</label>

                    <input type="text"
                           name="location"
                           placeholder="Enter campus location"
                           value="<c:out value='${location}'/>">
                </div>

            </div>

            <div class="search-actions">

                <button type="submit" class="search-btn">
                    Search Items
                </button>

                <a href="${pageContext.request.contextPath}/"
                   class="reset-btn">
                    Reset Filters
                </a>

            </div>

        </form>

    </section>

    <!-- Recently reported items -->
    <section>

        <h2 class="section-heading">

            <c:choose>
                <c:when test="${searchPerformed}">
                    Search Results
                </c:when>

                <c:otherwise>
                    Recently Reported Items
                </c:otherwise>
            </c:choose>

        </h2>

        <p class="section-subtitle">
            Browse the latest items reported by campus users.
        </p>

        <c:choose>

            <c:when test="${not empty items}">

                <div class="items-grid">

                    <c:forEach var="item" items="${items}">

                        <div class="item-card">

                            <c:choose>

                                <c:when test="${not empty item.imagePath}">

                                    <img class="item-image"
                                         src="${pageContext.request.contextPath}/uploads/${item.imagePath}"
                                         alt="Reported item image">

                                </c:when>

                                <c:otherwise>

                                    <div class="no-image">
                                        No Image Available
                                    </div>

                                </c:otherwise>

                            </c:choose>

                            <div class="item-content">

                                <h3>
                                    <c:out value="${item.title}"/>
                                </h3>

                                <c:choose>

                                    <c:when test="${item.itemType == 'LOST'}">
                                        <span class="tag lost-tag">LOST ITEM</span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="tag found-tag">FOUND ITEM</span>
                                    </c:otherwise>

                                </c:choose>

                                <c:choose>

                                    <c:when test="${item.status == 'RESOLVED'}">
                                        <span class="tag resolved-tag">RESOLVED</span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="tag open-tag">OPEN</span>
                                    </c:otherwise>

                                </c:choose>

                                <p>
                                    <strong>Description:</strong>
                                    <c:out value="${item.description}"/>
                                </p>

                                <p>
                                    <strong>Category:</strong>
                                    <c:out value="${item.category}"/>
                                </p>

                                <p>
                                    <strong>Location:</strong>
                                    <c:out value="${item.location}"/>
                                </p>

                            </div>

                        </div>

                    </c:forEach>

                </div>

            </c:when>

            <c:otherwise>

                <div class="empty">

                    <c:choose>

                        <c:when test="${searchPerformed}">
                            No matching items found. Try different filters.
                        </c:when>

                        <c:otherwise>
                            No items have been reported yet.
                        </c:otherwise>

                    </c:choose>

                </div>

            </c:otherwise>

        </c:choose>

    </section>

</main>

<footer>
    © 2026 Campus Lost & Found Portal | College Project
</footer>

</body>
</html>
