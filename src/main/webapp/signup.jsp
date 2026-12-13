
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Account | AromaTales</title>

    <!-- External CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/signup.css">
          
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

<div class="signup-container">

    <!-- LEFT BRANDING SECTION -->
    <section class="signup-image">

        <!-- ANIMATED FLOATING LEAVES -->
        <div class="leaf-decoration leaf-one"></div>
        <div class="leaf-decoration leaf-two"></div>
        <div class="leaf-decoration leaf-three"></div>
        <div class="leaf-decoration leaf-four"></div>
        <div class="leaf-decoration leaf-five"></div>
        <div class="leaf-decoration leaf-six"></div>

        <!-- BRAND LOGO -->
        <a href="${pageContext.request.contextPath}/Callrestaurant"
           class="brand">

            <span class="brand-icon">
                <i class="fa-solid fa-leaf"></i>
            </span>

            <span class="brand-name">AromaTales</span>

        </a>

        <div class="image-content">

            <span class="welcome-tag">
                GOOD FOOD, GOOD MOOD
            </span>

            <h1>
                Every flavor<br>
                has a story!
            </h1>

            <p>
                Discover delicious food, explore amazing restaurants
                and enjoy every bite delivered to your doorstep.
            </p>

        </div>

        <div class="image-footer">
            <i class="fa-solid fa-heart"></i>
            Made with love, served with flavor.
        </div>

    </section>


    <!-- RIGHT SIGNUP SECTION -->
    <section class="signup-form-section">

        <div class="form-wrapper">

            <!-- MOBILE LOGO -->
            <div class="mobile-logo">
                <i class="fa-solid fa-leaf"></i>
                <span>AromaTales</span>
            </div>


            <!-- FORM HEADING -->
            <div class="form-heading">

                <span class="eyebrow">
                    JOIN OUR FOOD COMMUNITY
                </span>

                <h1>Create your account</h1>

                <p>
                    Sign up and start exploring your favourite food.
                </p>

            </div>


            <!-- SIGNUP FORM -->
            <form action="${pageContext.request.contextPath}/signup"
                  method="post"
                  id="signupForm">


                <!-- SERVER-SIDE ERROR NOTIFICATION -->
                <%
                    String error = request.getParameter("error");
                    String errorMessage = null;

                    if ("email".equals(error)) {
                        errorMessage = "This email is already registered.";
                    } else if ("duplicate".equals(error)) {
                        errorMessage = "This phone number or email is already registered.";
                    } else if ("invalid".equals(error)) {
                        errorMessage = "Please enter valid details.";
                    } else if ("failed".equals(error)) {
                        errorMessage = "Registration failed. Please try again.";
                    }

                    if (errorMessage != null) {
                %>

                    <div class="server-error" id="errorNotification">

                        <span>
                            <%= errorMessage %>
                        </span>

                        <button type="button"
                                class="close-error"
                                onclick="closeError()"
                                aria-label="Close notification">

                            &times;

                        </button>

                    </div>

                <%
                    }
                %>


                <!-- FULL NAME -->
                <div class="input-group">

                    <label for="userName">Full Name</label>

                    <div class="input-box">

                        <i class="fa-regular fa-user"></i>

                        <input type="text"
                               id="userName"
                               name="userName"
                               placeholder="Enter your full name"
                               autocomplete="name"
                               minlength="2"
                               maxlength="100"
                               required>

                    </div>

                </div>


                <!-- EMAIL -->
                <div class="input-group">

                    <label for="email">Email Address</label>

                    <div class="input-box">

                        <i class="fa-regular fa-envelope"></i>

                        <input type="email"
                               id="email"
                               name="email"
                               placeholder="you@example.com"
                               autocomplete="email"
                               maxlength="150"
                               required>

                    </div>

                </div>


                <!-- MOBILE NUMBER -->
                <div class="input-group">

                    <label for="phone">Mobile Number</label>

                    <div class="input-box">

                        <i class="fa-solid fa-mobile-screen"></i>

                        <span class="country-code">+91</span>

                        <input type="tel"
                               id="phone"
                               name="phone"
                               placeholder="Enter 10-digit number"
                               pattern="[6-9][0-9]{9}"
                               maxlength="10"
                               inputmode="numeric"
                               autocomplete="tel-national"
                               required>

                    </div>

                </div>


                <!-- PASSWORD -->
                <div class="input-group">

                    <label for="password">Password</label>

                    <div class="input-box">

                        <i class="fa-solid fa-lock"></i>

                        <input type="password"
                               id="password"
                               name="password"
                               placeholder="Create a password"
                               minlength="8"
                               autocomplete="new-password"
                               required>

                        <button type="button"
                                class="password-toggle"
                                id="togglePassword"
                                aria-label="Show password"
                                aria-pressed="false">

                            <i class="fa-regular fa-eye"></i>

                        </button>

                    </div>

                    <small>Use at least 8 characters.</small>

                </div>


                <!-- TERMS -->
                <div class="terms">

                    <input type="checkbox"
                           id="terms"
                           required>

                    <label for="terms">

                        I agree to the

                        <a href="#">Terms of Service</a>

                        and

                        <a href="#">Privacy Policy</a>.

                    </label>

                </div>


                <!-- FRONTEND ERROR MESSAGE -->
                <p class="form-message"
                   id="formMessage"
                   role="alert"></p>


                <!-- SUBMIT BUTTON -->
                <button type="submit" class="signup-btn">

                    <span>Create Account</span>

                    <i class="fa-solid fa-arrow-right"></i>

                </button>

            </form>


            <!-- LOGIN LINK -->
            <div class="login-link">

                Already have an account?

                <a href="${pageContext.request.contextPath}/login.jsp">
                    Log in
                </a>

            </div>


            <!-- FOOTER -->
            <div class="form-bottom">
                © 2026 AromaTales. All rights reserved.
            </div>

        </div>

    </section>

</div>


<!-- INTERNAL JAVASCRIPT -->
<script>

    // Close Server Error Notification
    function closeError() {

        const notification =
            document.getElementById("errorNotification");

        if (notification) {
            notification.remove();
        }

    }


    // Show / Hide Password
    const passwordInput = document.getElementById("password");

    const togglePassword =
        document.getElementById("togglePassword");

    togglePassword.addEventListener("click", function () {

        const isPassword = passwordInput.type === "password";

        passwordInput.type = isPassword ? "text" : "password";

        togglePassword.innerHTML = isPassword
            ? '<i class="fa-regular fa-eye-slash"></i>'
            : '<i class="fa-regular fa-eye"></i>';

        togglePassword.setAttribute(
            "aria-label",
            isPassword ? "Hide password" : "Show password"
        );

        togglePassword.setAttribute("aria-pressed", isPassword);

    });


    // Basic Frontend Validation
    const signupForm = document.getElementById("signupForm");

    const formMessage = document.getElementById("formMessage");

    signupForm.addEventListener("submit", function (event) {

        formMessage.textContent = "";

        const name =
            document.getElementById("userName").value.trim();

        const phone =
            document.getElementById("phone").value.trim();

        const password = passwordInput.value;


        // Name Validation
        if (name.length < 2) {

            event.preventDefault();

            formMessage.textContent =
                "Please enter a valid full name.";

            return;
        }


        // Phone Validation
        if (!/^[6-9][0-9]{9}$/.test(phone)) {

            event.preventDefault();

            formMessage.textContent =
                "Please enter a valid 10-digit mobile number.";

            return;
        }


        // Password Validation
        if (password.length < 8) {

            event.preventDefault();

            formMessage.textContent =
                "Password must contain at least 8 characters.";

            return;
        }

    });

</script>

</body>
</html>
