
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String error = request.getParameter("error");
    String errorMessage = "";

    if ("invalid".equals(error)) {
        errorMessage = "Invalid email or password. Please try again.";
    } else if ("failed".equals(error)) {
        errorMessage = "Something went wrong. Please try again.";
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login | AromaTales</title>

    <!-- External CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/login.css">
          <link rel="stylesheet"
      href="${pageContext.request.contextPath}/botanical.css">

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

</head>

<body>

	<div class="botanical-layer">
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

    <!-- ERROR NOTIFICATION -->
    <% if (!errorMessage.isEmpty()) { %>

        <div class="server-error" id="errorNotification"
     style="
        position: fixed !important;
        top: 100px !important;
        right: 25px !important;
        left: auto !important;
        bottom: auto !important;
        z-index: 999999 !important;
        width: 360px !important;
        max-width: calc(100vw - 40px) !important;
        margin: 0 !important;
        transform: none !important;
     ">

            <span>
                <i class="fa-solid fa-circle-exclamation"></i>
                <%= errorMessage %>
            </span>

           <button type="button"
        onclick="closeError()"
        aria-label="Close notification"
        style="
            appearance: none;
            -webkit-appearance: none;
            border: none;
            outline: none;
            background: transparent;
            box-shadow: none;
            width: 28px;
            height: 28px;
            min-width: 28px;
            padding: 0;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #82786F;
            font-size: 20px;
            line-height: 1;
            cursor: pointer;
        ">
    &times;
</button>

        </div>

    <% } %>


    <!-- NAVBAR -->
    <header class="navbar">

        <a href="${pageContext.request.contextPath}/Callrestaurant"
           class="logo">

            <i class="fa-solid fa-leaf"></i>
            <span>AromaTales</span>

        </a>

        <a href="${pageContext.request.contextPath}/Callrestaurant"
           class="back-home">

            <i class="fa-solid fa-arrow-left"></i>
            Back to Home

        </a>

    </header>


    <!-- LOGIN SECTION -->
    <main class="login-container">

        <!-- LEFT CONTENT -->
        <section class="welcome-section">

            <span class="welcome-label">
                GOOD FOOD, GOOD MOOD
            </span>

            <h1>
                Your next<br>
                <span>delicious moment</span><br>
                starts here.
            </h1>

            <p>
                Sign in to explore flavors you love, discover new favorites
                and make every meal a little more special.
            </p>

            <div class="food-decoration">
                <i class="fa-solid fa-bowl-food"></i>
                <span>Made with love</span>
            </div>

        </section>


        <!-- RIGHT LOGIN FORM -->
        <section class="login-card">

            <div class="login-heading">

                <div class="leaf-icon">
                    <i class="fa-solid fa-leaf"></i>
                </div>

                <h2>Welcome Back!</h2>
                <p>Login to continue your food journey.</p>

            </div>


            <!-- LOGIN FORM -->
            <form action="${pageContext.request.contextPath}/login"
                  method="post">

                <!-- EMAIL -->
                <div class="form-group">

                    <label for="email">Email Address</label>

                    <div class="input-box">

                        <i class="fa-regular fa-envelope"></i>

                        <input type="email"
                               id="email"
                               name="email"
                               placeholder="Enter your email"
                               autocomplete="email"
                               required>

                    </div>

                </div>


                <!-- PASSWORD -->
                <div class="form-group">

                    <label for="password">Password</label>

                    <div class="input-box">

                        <i class="fa-solid fa-lock"></i>

                        <input type="password"
                               id="password"
                               name="password"
                               placeholder="Enter your password"
                               autocomplete="current-password"
                               required>

                        <button type="button"
                                class="toggle-password"
                                onclick="togglePassword()"
                                aria-label="Show password">

                            <i class="fa-regular fa-eye"
                               id="eyeIcon"></i>

                        </button>

                    </div>

                </div>


                <!-- OPTIONS -->
                <div class="form-options">

                    <label class="remember-me">

                        <input type="checkbox" name="rememberMe">
                        Remember me

                    </label>

                    <a href="#">
                        Forgot Password?
                    </a>

                </div>


                <!-- LOGIN BUTTON -->
                <button type="submit" class="login-btn">

                    Login
                    <i class="fa-solid fa-arrow-right"></i>

                </button>

            </form>


            <!-- SIGNUP LINK -->
            <div class="signup-link">

                Don't have an account?

                <a href="${pageContext.request.contextPath}/signup.jsp">
                    Sign Up
                </a>

            </div>


            <!-- FOOTER TEXT -->
            <div class="login-footer">

                <span></span>
                <p>Every flavor has a story!</p>
                <span></span>

            </div>

        </section>

    </main>


    <!-- INTERNAL JAVASCRIPT -->
    <script>

        // Show / Hide Password
        function togglePassword() {

            let password = document.getElementById("password");
            let eyeIcon = document.getElementById("eyeIcon");

            if (password.type === "password") {

                password.type = "text";
                eyeIcon.classList.remove("fa-eye");
                eyeIcon.classList.add("fa-eye-slash");

            } else {

                password.type = "password";
                eyeIcon.classList.remove("fa-eye-slash");
                eyeIcon.classList.add("fa-eye");

            }
        }


        // Close Error Notification
        function closeError() {

            const notification =
                document.getElementById("errorNotification");

            if (notification) {
                notification.remove();
            }
        }

    </script>

</body>
</html>
