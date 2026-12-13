
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>AromaTales | Every flavor has a story!</title>

    <!-- Automatically open Restaurant Home Page after intro -->
    <meta http-equiv="refresh"
          content="8;url=${pageContext.request.contextPath}/Callrestaurant">

    <!-- External CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/splash.css">

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">

    <!-- Leaf Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

</head>

<body>

    <main class="splash-screen">

        <!-- Background glow -->
        <div class="background-glow glow-one"></div>
        <div class="background-glow glow-two"></div>

        <!-- Falling Leaves -->
        <div class="falling-leaves" aria-hidden="true">

            <i class="fa-solid fa-leaf leaf leaf-1"></i>
            <i class="fa-solid fa-leaf leaf leaf-2"></i>
            <i class="fa-solid fa-leaf leaf leaf-3"></i>
            <i class="fa-solid fa-leaf leaf leaf-4"></i>
            <i class="fa-solid fa-leaf leaf leaf-5"></i>
            <i class="fa-solid fa-leaf leaf leaf-6"></i>
            <i class="fa-solid fa-leaf leaf leaf-7"></i>
            <i class="fa-solid fa-leaf leaf leaf-8"></i>
            <i class="fa-solid fa-leaf leaf leaf-9"></i>
            <i class="fa-solid fa-leaf leaf leaf-10"></i>

        </div>

        <!-- Main Brand Content -->
        <section class="brand-content">

            <!-- Brand Logo -->
            <div class="brand-logo">

                <div class="logo-leaf">
                    <i class="fa-solid fa-leaf"></i>
                </div>

                <h1>
                    Aroma<span>Tales</span>
                </h1>

            </div>

            <!-- Tagline -->
            <p class="tagline">
                Every flavor has a story!
            </p>

            <!-- Decorative Divider -->
            <div class="brand-divider">

                <span></span>
                <i class="fa-solid fa-leaf"></i>
                <span></span>

            </div>

            <!-- Interactive Leaf -->
            <div class="aroma-interaction">

                <p class="touch-text">
                    A little touch of nature
                </p>

                <!-- CSS-only interaction -->
                <input type="checkbox"
                       id="aroma-trigger"
                       class="aroma-checkbox">

                <label for="aroma-trigger"
                       class="touch-leaf"
                       aria-label="Touch the leaf to release aroma">

                    <i class="fa-solid fa-leaf"></i>

                </label>

                <!-- Aroma Waves -->
                <div class="aroma-cloud" aria-hidden="true">

                    <span class="smell-wave wave-one"></span>
                    <span class="smell-wave wave-two"></span>
                    <span class="smell-wave wave-three"></span>
                    <span class="smell-wave wave-four"></span>
                    <span class="smell-wave wave-five"></span>

                </div>

                <p class="aroma-message">
                    Let the aroma tell its story...
                </p>

            </div>

        </section>

        <!-- Bottom Branding -->
        <div class="bottom-text">

            <span>CRAFTED WITH LOVE</span>
            <span class="bottom-dot">•</span>
            <span>SERVED WITH PASSION</span>

        </div>

        <!-- Enter Homepage Link -->
        <a href="${pageContext.request.contextPath}/Callrestaurant"
           class="enter-link">

            Enter AromaTales
            <i class="fa-solid fa-arrow-right"></i>

        </a>

    </main>

</body>
</html>
