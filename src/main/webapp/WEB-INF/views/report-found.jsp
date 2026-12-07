<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Report Found Item</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 620px;
            margin: 30px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px #0001;
        }

        h2 {
            color: #166534;
            text-align: center;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: 500;
        }

        input, textarea, select {
            width: 100%;
            padding: 12px;
            margin-top: 7px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 15px;
        }

        input[type="file"] {
            background: #f8fafc;
        }

        small {
            display: block;
            color: #64748b;
            margin-top: 7px;
        }

        button {
            width: 100%;
            padding: 14px;
            margin-top: 22px;
            background: #16a34a;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            font-size: 16px;
        }

        button:hover {
            background: #15803d;
        }

        .error {
            color: #dc2626;
            background: #fee2e2;
            padding: 10px;
            border-radius: 6px;
            margin-top: 12px;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 18px;
            color: #16a34a;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Report Found Item</h2>

    <!-- Error Message -->
    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

    <!-- Found Item Form -->
    <form action="${pageContext.request.contextPath}/items/save"
          method="post"
          enctype="multipart/form-data">

        <!-- Item Name -->
        <label>Item Name</label>
        <input type="text"
               name="title"
               placeholder="Enter item name"
               required>

        <!-- Description -->
        <label>Description</label>
        <textarea name="description"
                  rows="4"
                  placeholder="Describe the found item"></textarea>

        <!-- Category -->
        <label>Category</label>
        <select name="category" required>
            <option value="">Select Category</option>
            <option value="Electronics">Electronics</option>
            <option value="Books">Books</option>
            <option value="Accessories">Accessories</option>
            <option value="Documents">Documents</option>
            <option value="Other">Other</option>
        </select>

        <!-- Found Location -->
        <label>Found Location</label>
        <input type="text"
               name="location"
               placeholder="Where did you find it?"
               required>

        <!-- Image Upload -->
        <label>Upload Item Image</label>
        <input type="file"
               id="image"
               name="image"
               accept=".jpg,.jpeg,.png,.webp,image/jpeg,image/png,image/webp">

        <small>
            Allowed formats: JPG, PNG, WEBP. Maximum size: 5 MB.
        </small>

        <!-- Item Type -->
        <input type="hidden"
               name="itemType"
               value="FOUND">

        <!-- Submit -->
        <button type="submit">
            Submit Found Item
        </button>

    </form>

    <a class="back-link"
       href="${pageContext.request.contextPath}/">
        Back to Home
    </a>

</div>

<script>
    document.querySelector("form").addEventListener("submit", function(e) {

        const fileInput = document.getElementById("image");
        const file = fileInput.files[0];

        if (file) {

            const allowedTypes = [
                "image/jpeg",
                "image/png",
                "image/webp"
            ];

            if (!allowedTypes.includes(file.type)) {
                alert("Please select a JPG, PNG or WEBP image.");
                e.preventDefault();
                return;
            }

            if (file.size > 5 * 1024 * 1024) {
                alert("Image size must be below 5 MB.");
                e.preventDefault();
            }
        }
    });
</script>

</body>
</html>
