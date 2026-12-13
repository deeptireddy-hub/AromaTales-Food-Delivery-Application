
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Help & Support | AromaTales</title>

    <link rel="stylesheet" href="help-support.css">
    <link rel="stylesheet" href="botanical.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
</head>
<body>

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

        <a href="${pageContext.request.contextPath}/profile">
            <i class="fa-regular fa-user"></i> Profile
        </a>
    </nav>
</header>

    <main class="help-container">

        <!-- Heading -->
        <section class="help-hero">
            <span class="eyebrow">WE ARE HERE FOR YOU</span>
            <h1>How can we <span>help</span> you?</h1>
            <p>Need assistance? Find answers or get in touch with our support team.</p>
        </section>

        <!-- Support options -->
        <section class="support-grid">

            <div class="support-card">
                <div class="support-icon">
                    <i class="fa-solid fa-box"></i>
                </div>
                <h3>Order Issues</h3>
                <p>Having trouble with your order or delivery?</p>
                <a href="#report-issue">Get help <i class="fa-solid fa-arrow-right"></i></a>
            </div>

            <div class="support-card">
                <div class="support-icon">
                    <i class="fa-solid fa-credit-card"></i>
                </div>
                <h3>Payment Issues</h3>
                <p>Questions about payments, refunds or transactions?</p>
                <a href="#report-issue">Get help <i class="fa-solid fa-arrow-right"></i></a>
            </div>

            <div class="support-card">
                <div class="support-icon">
                    <i class="fa-solid fa-headset"></i>
                </div>
                <h3>Contact Support</h3>
                <p>Need a little more help? We're here to listen.</p>
                <a href="#contact-support">Contact us <i class="fa-solid fa-arrow-right"></i></a>
            </div>

        </section>

        <!-- FAQs -->
        <section class="faq-section">
            <div class="section-heading">
                <span class="eyebrow">QUICK ANSWERS</span>
                <h2>Frequently Asked Questions</h2>
                <p>Find answers to some common questions.</p>
            </div>

            <div class="faq-list">

                <div class="faq-item">
                    <button class="faq-question" type="button">
                        How can I track my order?
                        <i class="fa-solid fa-chevron-down"></i>
                    </button>
                    <div class="faq-answer">
                        <p>Visit the My Orders section in your profile to view your order details and current order status.</p>
                    </div>
                </div>

                <div class="faq-item">
                    <button class="faq-question" type="button">
                        Can I cancel my order?
                        <i class="fa-solid fa-chevron-down"></i>
                    </button>
                    <div class="faq-answer">
                        <p>Order cancellation depends on the order status. Please check your order details or contact support for assistance.</p>
                    </div>
                </div>

                <div class="faq-item">
                    <button class="faq-question" type="button">
                        What should I do if I receive the wrong item?
                        <i class="fa-solid fa-chevron-down"></i>
                    </button>
                    <div class="faq-answer">
                        <p>You can report the issue using the Report an Issue section below. Include your order details and a description of the problem.</p>
                    </div>
                </div>

                <div class="faq-item">
                    <button class="faq-question" type="button">
                        What if my payment fails?
                        <i class="fa-solid fa-chevron-down"></i>
                    </button>
                    <div class="faq-answer">
                        <p>Check your payment status before trying again. If money was deducted but your order was not placed, report the issue to our support team.</p>
                    </div>
                </div>

                <div class="faq-item">
                    <button class="faq-question" type="button">
                        How can I update my profile details?
                        <i class="fa-solid fa-chevron-down"></i>
                    </button>
                    <div class="faq-answer">
                        <p>Open your Profile page and select Edit Profile to update your name, email address or phone number.</p>
                    </div>
                </div>

            </div>
        </section>

        <!-- Contact Support -->
        <section class="contact-section" id="contact-support">
            <div class="contact-icon">
                <i class="fa-solid fa-comments"></i>
            </div>
            <div class="contact-content">
                <span class="eyebrow">NEED MORE HELP?</span>
                <h2>We're happy to help!</h2>
                <p>Can't find what you're looking for? Send us your concern through the issue form below.</p>
                <a href="#report-issue" class="contact-button">Get in touch</a>
            </div>
        </section>

        <!-- Report Issue -->
        <section class="report-section" id="report-issue">
            <div class="section-heading">
                <span class="eyebrow">TELL US WHAT HAPPENED</span>
                <h2>Report an Issue</h2>
                <p>Share the details and we'll look into it.</p>
            </div>

            <form class="report-form" id="issueForm">

                <div class="form-group">
                    <label for="issueType">Issue Type</label>
                    <select id="issueType" name="issueType" required>
                        <option value="">Select an issue</option>
                        <option value="Order Issue">Order Issue</option>
                        <option value="Payment Issue">Payment Issue</option>
                        <option value="Delivery Issue">Delivery Issue</option>
                        <option value="Food Quality">Food Quality</option>
                        <option value="Account Issue">Account Issue</option>
                        <option value="Other">Other</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="orderId">Order ID <span>(Optional)</span></label>
                    <input type="text" id="orderId" name="orderId"
                           placeholder="Enter your order ID">
                </div>

                <div class="form-group">
                    <label for="issueDescription">Describe your issue</label>
                    <textarea id="issueDescription" name="issueDescription"
                              rows="5" maxlength="1000"
                              placeholder="Please explain your concern..." required></textarea>
                </div>

                <button type="submit" class="submit-button">
                    Submit Issue <i class="fa-solid fa-arrow-right"></i>
                </button>

                <p class="form-note" id="formNote">
                    Issue submission will be available once the support backend is connected.
                </p>

            </form>
        </section>

    </main>

    <footer class="footer">
        <span>© 2026 AromaTales.Every flavor has a story!</span>
    </footer>

    <script>
        // FAQ expand and collapse
        const faqItems = document.querySelectorAll(".faq-item");

        faqItems.forEach(function(item) {
            const question = item.querySelector(".faq-question");

            question.addEventListener("click", function() {
                item.classList.toggle("active");
            });
        });

        // Form UI only - backend will be connected later
        document.getElementById("issueForm").addEventListener("submit", function(event) {
            event.preventDefault();
            document.getElementById("formNote").textContent =
                "Thank you! Issue submission will be enabled when the support backend is connected.";
        });
    </script>

</body>
</html>
