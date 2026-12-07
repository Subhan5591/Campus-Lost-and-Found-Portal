<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | Campus Lost & Found</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #f5f8fc;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
            color: #172b4d;
        }

        .container {
            width: 100%;
            max-width: 430px;
            background: white;
            padding: 38px;
            border: 1px solid #e5eaf2;
            border-radius: 14px;
            box-shadow: 0 12px 35px rgba(25, 50, 90, 0.07);
        }

        .logo {
            color: #2563eb;
            font-size: 15px;
            font-weight: bold;
            margin-bottom: 28px;
        }

        h1 {
            font-size: 27px;
            margin-bottom: 9px;
        }

        .subtitle {
            color: #718096;
            font-size: 14px;
            margin-bottom: 28px;
            line-height: 1.5;
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #dce3ed;
            border-radius: 8px;
            outline: none;
            margin-bottom: 19px;
            font-size: 14px;
        }

        input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.10);
        }

        button {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 8px;
            background: #2563eb;
            color: white;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        .message {
            padding: 11px;
            border-radius: 7px;
            font-size: 13px;
            margin-bottom: 18px;
            background: #fef2f2;
            color: #b91c1c;
        }

        .footer {
            text-align: center;
            font-size: 14px;
            color: #718096;
            margin-top: 23px;
        }

        .footer a {
            color: #2563eb;
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="logo">CAMPUS LOST & FOUND</div>

    <h1>Create account</h1>

    <p class="subtitle">
        Join your campus community and help reunite people with their belongings.
    </p>

    <% if (request.getAttribute("errorMessage") != null) { %>
        <div class="message">
            <%= request.getAttribute("errorMessage") %>
        </div>
    <% } %>

    <form action="${pageContext.request.contextPath}/register" method="post">

        <label>Full Name</label>
        <input type="text" name="name"
               placeholder="Enter your full name" required>

        <label>University Email</label>
        <input type="email" name="email"
               placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="password"
               placeholder="Minimum 8 characters"
               minlength="8" required>

        <button type="submit">Create Account</button>

    </form>

    <div class="footer">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">Login</a>
    </div>

</div>

</body>
</html>
