# 🍃 AromaTales – Food Delivery Application

### Every flavor has a story!

AromaTales is a full-stack food delivery web application designed to provide customers with a smooth and convenient online food ordering experience. It allows customers to explore restaurants, browse menus, add food items to their cart, and place orders.

The application also provides dedicated management functionalities for Super Admins and Delivery Partners to manage restaurant operations and delivery activities.

---

## 🌟 Project Overview

AromaTales is developed using Java-based web technologies with a MySQL database. The application follows a structured architecture using Servlets, JSP, DAO, and JDBC for handling business logic and database operations.

## 🛠️ Technologies Used

| Category | Technologies |
|---|---|
| Backend | Java, Jakarta Servlets, JSP |
| Frontend | HTML, CSS |
| Database | MySQL |
| Database Connectivity | JDBC |
| Server | Apache Tomcat 10.1 |
| IDE | Eclipse IDE |
| Architecture | DAO Pattern |

## ✨ Key Features

### 👤 Customer Module
- Customer registration and login.
- Browse available restaurants.
- Explore restaurant menus.
- View food item details and prices.
- Add items to cart.
- Manage cart items.
- Place food orders.
- View order details and order status.
- Manage customer profile.

### 🛠️ Super Admin Module
- Super Admin authentication.
- Manage restaurants.
- Manage food categories.
- Manage menu items.
- Manage customer and administrative data.
- Manage delivery partners.
- Manage orders and update order statuses.
- Manage delivery operations.

### 🚚 Delivery Partner Module
- Delivery Partner dashboard.
- View assigned orders.
- View delivery-related information.
- Update availability status.

## 🗄️ Database

MySQL is used to store and manage application data.

The application uses JDBC to establish database connectivity and DAO classes to perform database operations.

## 📁 Project Structure

```text
AromaTales/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── aromatales/
│       │           ├── controllers/
│       │           ├── dao/
│       │           ├── daoimplementation/
│       │           ├── model/
│       │           └── utility/
│       │
│       └── webapp/
│           ├── images/
│           ├── WEB-INF/
│           └── JSP files and CSS files
│
├── .gitignore
├── .classpath
└── .project
```

*Note: The structure above represents the main project organization.*

## ⚙️ How to Run the Project

1. Clone the repository:

   ```bash
   git clone https://github.com/deeptireddy-hub/AromaTales-Food-Delivery-Application.git
   ```

2. Open Eclipse IDE.

3. Import the project as an existing project.

4. Configure the MySQL database and create the required database and tables.

5. Configure database connectivity in the DBConnection utility class.

6. Add the MySQL JDBC driver to the project.

7. Configure Apache Tomcat 10.1.

8. Run the project on the server.

9. Open the application in your browser.

## 🎨 Application Theme

AromaTales uses a warm, nature-inspired visual theme with earthy colors and elegant typography to create a welcoming food-ordering experience.

**Color Palette:**
- `#8A5F41`
- `#A77F60`
- `#F3E4C9`
- `#CCD67F`

## 👩‍💻 Developer

**Deepti Reddy**

- GitHub: [deeptireddy-hub](https://github.com/deeptireddy-hub)
- Project Repository: [AromaTales – Food Delivery Application](https://github.com/deeptireddy-hub/AromaTales-Food-Delivery-Application)

---

*Every flavor has a story! 🍃*
