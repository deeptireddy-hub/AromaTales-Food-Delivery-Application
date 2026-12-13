
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String error = (String) request.getAttribute("error");
    String success = request.getParameter("success");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Change Password | AromaTales</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/profile.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/botanical.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

    <style>
        .password-card {
            max-width: 650px;
            margin: 35px auto 70px;
            padding: 38px;
            background: rgba(255,255,255,0.9);
            border: 1px solid rgba(138,95,65,0.15);
            border-radius: 22px;
            box-shadow: 0 12px 35px rgba(73,56,44,0.08);
        }

        .password-card h2 {
            font-family: 'Playfair Display', serif;
            color: #49382C;
            margin: 10px 0;
        }

        .password-card .description {
            color: #88796D;
            margin-bottom: 28px;
            font-size: 14px;
        }

        .password-form {
            display: flex;
            flex-direction: column;
            gap: 22px;
        }

        .password-group label {
            display: block;
            margin-bottom: 9px;
            color: #49382C;
            font-weight: 600;
            font-size: 14px;
        }

        .password-input {
            display: flex;
            align-items: center;
            gap: 12px;
            background: #FAF7F0;
            border: 1px solid #E6D9CB;
            border-radius: 12px;
            padding: 0 15px;
        }

        .password-input:focus-within {
            border-color: #8A5F41;
            box-shadow: 0 0 0 3px rgba(138,95,65,0.1);
        }

        .password-input > i {
            color: #A77F60;
        }

        .password-input input {
            flex: 1;
            min-width: 0;
            padding: 15px 0;
            border: none;
            outline: none;
            background: transparent;
            color: #49382C;
            font-family: 'DM Sans', sans-serif;
        }

        .toggle-password {
            border: none;
            background: transparent;
            color: #8A5F41;
            cursor: pointer;
            padding: 5px;
        }

        .password-message {
            padding: 13px 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .password-error {
            color: #A33B2D;
            background: #FFF0ED;
            border: 1px solid #F0C7BE;
        }

        .password-success {
            color: #376B43;
            background: #EDF7ED;
            border: 1px solid #C9E4CC;
        }

        .password-actions {
            display: flex;
            justify-content: flex-end;
            gap: 14px;
            margin-top: 10px;
        }

        .password-actions a,
        .password-actions button {
            padding: 13px 22px;
            border-radius: 10px;
            font-family: 'DM Sans', sans-serif;
            font-weight: 600;
            font-size: 14px;
            text-decoration: none;
            cursor: pointer;
        }

        .password-cancel {
            color: #8A5F41;
            border: 1px solid #D8C4B2;
        }

        .password-submit {
            color: white;
            background: #8A5F41;
            border: 1px solid #8A5F41;
        }

        .password-submit:hover {
            background: #704A32;
        }

        @media(max-width:600px) {
            .password-card {
                padding: 24px 18px;
            }

            .password-actions {
                flex-direction: column-reverse;
            }

            .password-actions a,
            .password-actions button {
                text-align: center;
            }
        }
    </style>
</head>

<body>

    <!-- Botanical Animation -->
    <div class="botanical-layer">
        <div class="botanical-glow glow-left"></div>
        <div class="botanical-glow glow-right"></div>

        <i class="fa-solid fa-leaf botanical-leaf leaf-1"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-2"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-3"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-4"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-5"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-6"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-7"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-8"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-9"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-10"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-11"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-12"></i>
    </div>

    <!-- Navbar -->
    <header class="navbar">
        <a href="${pageContext.request.contextPath}/Callrestaurant"
           class="logo">
            <i class="fa-solid fa-leaf"></i>
            <span>AromaTales</span>
        </a>

        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/Callrestaurant">Home</a>
            <a href="${pageContext.request.contextPath}/cart.jsp">
                <i class="fa-solid fa-bag-shopping"></i> Cart
            </a>
            <a href="${pageContext.request.contextPath}/profile" class="active">
                <i class="fa-regular fa-user"></i> Profile
            </a>
        </nav>
    </header>

    <main class="profile-container">

        <section class="page-heading">
            <span class="eyebrow">ACCOUNT SECURITY</span>
            <h1>Change Password</h1>
            <p>Keep your AromaTales account safe and secure.</p>
        </section>

        <section class="password-card">

            <h2>Update Your Password</h2>
            <p class="description">
                Enter your current password and choose a new one.
            </p>

            <% if (error != null) { %>
                <div class="password-message password-error">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <%= error %>
                </div>
            <% } %>

            <% if ("1".equals(success)) { %>
                <div class="password-message password-success">
                    <i class="fa-solid fa-circle-check"></i>
                    Password changed successfully!
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/change-password"
                  method="post"
                  class="password-form">

                <div class="password-group">
                    <label for="currentPassword">Current Password</label>
                    <div class="password-input">
                        <i class="fa-solid fa-lock"></i>
                        <input type="password"
                               id="currentPassword"
                               name="currentPassword"
                               placeholder="Enter current password"
                               required>
                        <button type="button" class="toggle-password"
                                onclick="togglePassword('currentPassword', this)">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>
                </div>

                <div class="password-group">
                    <label for="newPassword">New Password</label>
                    <div class="password-input">
                        <i class="fa-solid fa-key"></i>
                        <input type="password"
                               id="newPassword"
                               name="newPassword"
                               placeholder="Enter new password"
                               minlength="8"
                               required>
                        <button type="button" class="toggle-password"
                                onclick="togglePassword('newPassword', this)">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>
                </div>

                <div class="password-group">
                    <label for="confirmPassword">Confirm New Password</label>
                    <div class="password-input">
                        <i class="fa-solid fa-shield-halved"></i>
                        <input type="password"
                               id="confirmPassword"
                               name="confirmPassword"
                               placeholder="Confirm new password"
                               minlength="8"
                               required>
                        <button type="button" class="toggle-password"
                                onclick="togglePassword('confirmPassword', this)">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>
                </div>

                <div class="password-actions">
                    <a href="${pageContext.request.contextPath}/profile"
                       class="password-cancel">
                        Cancel
                    </a>

                    <button type="submit" class="password-submit">
                        <i class="fa-solid fa-check"></i>
                        Update Password
                    </button>
                </div>

            </form>

        </section>

    </main>

    <footer>
        <p>© 2026 AromaTales. Every flavor has a story!</p>
    </footer>

    <script>
        function togglePassword(inputId, button) {
            const input = document.getElementById(inputId);
            const icon = button.querySelector("i");

            if (input.type === "password") {
                input.type = "text";
                icon.classList.replace("fa-eye", "fa-eye-slash");
            } else {
                input.type = "password";
                icon.classList.replace("fa-eye-slash", "fa-eye");
            }
        }
    </script>

</body>
</html>
