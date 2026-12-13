
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="org.json.JSONObject" %>

<%
    String contextPath = request.getContextPath();

    String razorpayOrderId =
        (String) request.getAttribute("razorpayOrderId");

    String razorpayKeyId =
        (String) request.getAttribute("razorpayKeyId");

    Long razorpayAmount =
        (Long) request.getAttribute("razorpayAmount");

    Double paymentTotal =
        (Double) request.getAttribute("paymentTotal");

    // Current logged-in user's details
    String customerName =
        (String) request.getAttribute("customerName");

    String customerEmail =
        (String) request.getAttribute("customerEmail");

    String customerPhone =
        (String) request.getAttribute("customerPhone");

    if (razorpayOrderId == null || razorpayKeyId == null
            || razorpayAmount == null || paymentTotal == null) {

        response.sendRedirect(contextPath + "/checkout");
        return;
    }

    if (customerName == null) customerName = "";
    if (customerEmail == null) customerEmail = "";
    if (customerPhone == null) customerPhone = "";

    // Safely encode values for JavaScript
    String jsCustomerName = JSONObject.quote(customerName);
    String jsCustomerEmail = JSONObject.quote(customerEmail);
    String jsCustomerPhone = JSONObject.quote(customerPhone);

    String jsKeyId = JSONObject.quote(razorpayKeyId);
    String jsOrderId = JSONObject.quote(razorpayOrderId);
    String jsContextPath = JSONObject.quote(contextPath);
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Payment | AromaTales</title>

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <!-- Payment CSS -->
    <link rel="stylesheet"
          href="<%= contextPath %>/payment.css">

    <!-- Botanical Animation CSS -->
    <link rel="stylesheet"
          href="<%= contextPath %>/botanical.css">

</head>

<body>

    <!-- Botanical Falling Leaves -->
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


    <!-- Payment Container -->
    <div class="payment-container">

        <!-- Brand -->
        <div class="brand">

            <span class="brand-icon">
                <i class="fa-solid fa-leaf"></i>
            </span>

            <h1>AromaTales</h1>

            <p>Every flavor has a story!</p>

        </div>


        <!-- Payment Card -->
        <div class="payment-card">

            <%
                String paymentError =
                    (String) session.getAttribute("paymentError");

                if (paymentError != null) {
                    session.removeAttribute("paymentError");
            %>

                <div class="payment-error">

                    <i class="fa-solid fa-circle-exclamation"></i>

                    <%= paymentError %>

                </div>

            <%
                }
            %>


            <div class="secure-icon">

                <i class="fa-solid fa-shield-halved"></i>

            </div>

            <h2>Complete Your Payment</h2>

            <p class="description">
                You're just one step away from enjoying your food.
            </p>


            <!-- Amount -->
            <div class="amount-section">

                <span>Total Amount</span>

                <h2>
                    ₹<%= String.format("%.2f", paymentTotal) %>
                </h2>

            </div>


            <!-- Pay Button -->
            <button type="button" id="payButton">
                Pay Securely
            </button>

            <p class="secure-message">
                Secure payment powered by Razorpay
            </p>

        </div>


        <p class="footer-text">
            Thank you for choosing AromaTales!
        </p>

    </div>


    <!-- Razorpay Checkout -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <script>

        const contextPath = <%= jsContextPath %>;

        const options = {

            key: <%= jsKeyId %>,

            amount: <%= razorpayAmount %>,

            currency: "INR",

            name: "AromaTales",

            description: "Food Order Payment",

            order_id: <%= jsOrderId %>,


            // CURRENT LOGGED-IN USER DETAILS
            prefill: {

                name: <%= jsCustomerName %>,

                email: <%= jsCustomerEmail %>,

                contact: <%= jsCustomerPhone %>

            },


            // SUCCESSFUL PAYMENT
            handler: function (response) {

                const form = document.createElement("form");

                form.method = "POST";

                form.action = contextPath + "/verify-payment";

                const fields = {

                    razorpay_payment_id:
                        response.razorpay_payment_id,

                    razorpay_order_id:
                        response.razorpay_order_id,

                    razorpay_signature:
                        response.razorpay_signature

                };

                for (const key in fields) {

                    const input = document.createElement("input");

                    input.type = "hidden";

                    input.name = key;

                    input.value = fields[key];

                    form.appendChild(input);

                }

                document.body.appendChild(form);

                form.submit();

            },


            // BRAND THEME
            theme: {

                color: "#8A5F41"

            },


            // MODAL CLOSE
            modal: {

                ondismiss: function () {

                    alert(
                        "Payment was not completed. You can try again."
                    );

                }

            }

        };


        // CREATE RAZORPAY INSTANCE
        const razorpay = new Razorpay(options);


        // FAILED PAYMENT EVENT
        razorpay.on('payment.failed', function (response) {

            const error = response.error || {};

            const metadata = error.metadata || {};

            const failedPaymentId = metadata.payment_id || "";

            const failedOrderId = metadata.order_id || "";


            // Send failure details to server
            const form = document.createElement("form");

            form.method = "POST";

            form.action = contextPath + "/payment-failed";


            const fields = {

                razorpay_payment_id: failedPaymentId,

                razorpay_order_id: failedOrderId,

                error_description:
                    error.description || "Payment failed"

            };


            for (const key in fields) {

                const input = document.createElement("input");

                input.type = "hidden";

                input.name = key;

                input.value = fields[key];

                form.appendChild(input);

            }


            document.body.appendChild(form);

            form.submit();

        });


        // PAY BUTTON CLICK
        document.getElementById("payButton").addEventListener(

            "click",

            function () {

                razorpay.open();

            }

        );

    </script>

</body>
</html>
