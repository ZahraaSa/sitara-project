# 2500 — Hall Booking & Management System

A full-stack web application built with **PHP**, **MySQL**, **HTML5**, **CSS3**, and **JavaScript** for showcasing event halls, publishing news, and managing bookings through a dedicated admin dashboard.

---

## Features

### User-Facing Website
- **Interactive Homepage:** Hero image slider, About section, latest News grid, and photo Gallery.
- **Halls & Details:** Browse available halls/products (`products.php`) and view full details (`details.php`).
- **User Authentication:** Account registration (`signup.php`), login (`auth/login.php`), logout (`auth/logout.php`), and account deletion (`auth/delete-account.php`).
- **Responsive Design:** Dedicated responsive stylesheet (`responsive.css`) for desktop and mobile screens.

### Admin Dashboard
- **Overview Panel:** Central admin dashboard (`admin/dashboard.php`).
- **Hall Management (CRUD):** View (`halls.php`), add (`add-hall.php`), edit (`edit-hall.php`), and delete (`delete-hall.php`) halls.
- **Bookings Management:** Review and manage customer reservations (`admin/bookings.php`).
- **News Management:** Publish and manage website announcements (`admin/news.php`).

---

## Tech Stack

- **Frontend:** HTML5, CSS3, JavaScript
- **Backend:** PHP
- **Database:** MySQL (via XAMPP)

---

## Project Structure

```text
2500/
├── admin/                  # Admin panel (dashboard, halls CRUD, bookings, news)
├── assets/
│   ├── css/                # Stylesheets (homepage, layout, admin, responsive)
│   ├── images/             # Hero slider, gallery, and UI images
│   └── js/                 # Client-side scripts (slider, account, admin)
├── auth/                   # Authentication logic (login, logout, delete account)
├── config/
│   └── database.php        # Database connection settings
|__  database               # Database sql file
├── includes/               # Reusable layout components (header, footer, admin partials)
├── index.php               # Main landing page
├── products.php            # Halls / listings page
├── details.php             # Single item details page
└── signup.php              # User registration page
```

---
## Installation & Setup (Local / XAMPP)

1. **Clone the repository** into your XAMPP `htdocs` directory:
   ```bash
   git clone [https://github.com/ZahraaSa/25-00-project.git](https://github.com/ZahraaSa/25-00-project.git)
   ```

2. **Start Apache & MySQL** from the XAMPP Control Panel.


3. **Run the Project:**
   - Open your browser and navigate to:
     ```text
     http://localhost/25%2000%20project/2500/
     ```

---

## Author

- **Zahraa** — [GitHub Profile](https://github.com/ZahraaSa)
- **Omar** - [GitHub Profile](https://github.com/omaarramadan00-cloud)
