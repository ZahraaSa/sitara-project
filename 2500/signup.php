
<?php
session_start();

// If user is already logged in, redirect him
if (isset($_SESSION['user_id'])) {
    if (($_SESSION['role'] ?? '') === 'admin') {
        header("Location: admin/dashboard.php");
    } else {
        header("Location: index.php");
    }
    exit();
}

require_once __DIR__ . '/config/database.php';

$error_message = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $name = trim($_POST['username'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $confirm_password = $_POST['confirm_password'] ?? '';

    // Check empty fields
    if ($name === '' || $email === '' || $password === '' || $confirm_password === '') {
        $error_message = 'Please fill in all fields.';

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error_message = 'Please enter a valid email address.';

    } elseif ($password !== $confirm_password) {
        $error_message = 'Passwords do not match.';

    } elseif (strlen($password) < 6) {
        $error_message = 'Password must be at least 6 characters.';

    } else {

        try {

            // Check if name or email already exists
            $sql = "SELECT id FROM users
                    WHERE name = :name OR email = :email
                    LIMIT 1";
            $stmt = $pdo->prepare($sql);
            $stmt->execute(['name' => $name, 'email' => $email]);

            if ($stmt->fetch()) {

                $error_message = 'This name or email is already registered.';

            } else {

                // Hash password before saving
                $hashed_password = password_hash($password, PASSWORD_DEFAULT);

                // Insert new user
                $sql = "INSERT INTO users (name, email, password, role)
                        VALUES (:name, :email, :password, :role)";

                $stmt = $pdo->prepare($sql);

                $stmt->execute([
                    'name' => $name,
                    'email' => $email,
                    'password' => $hashed_password,
                    'role' => 'user'
                ]);

                // Redirect to Login after successful registration
                header("Location: auth/login.php?registered=1");
                exit();
            }

        } catch (PDOException $e) {

            if ($e->getCode() == '23000') {
                $error_message = 'This name or email is already registered.';
            } else {
                $error_message = 'Registration failed. Please try again.';
            }
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>25:00 — Sign Up</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Amiri:wght@400;600&family=Inter:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="assets/css/style.css">
    <link rel="stylesheet" href="assets/css/responsive.css">

    <style>
        body.login-page {
            background-image: url("assets/images/login-bg.jpg.jpeg");
            background-size: cover;
            background-position: center;
            color: var(--color-text);
            font-family: var(--font-en);
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            justify-content: center;
            padding-left: var(--space-2xl);
            min-height: 100vh;
        }

        body.login-page h1,
        body.login-page form,
        body.login-page a,
        body.login-page p {
            position: relative;
            z-index: 2;
        }

        .login-man {
            position: fixed;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            height: 75vh;
            width: auto;
            pointer-events: none;
            z-index: 1;
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            padding: 8px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        input[type="submit"] {
            padding: 10px;
            background-color: var(--color-wine);
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        a {
            margin-top: 10px;
            margin-left: 88px;
            color: var(--color-gold);
        }
    </style>
</head>

<body class="login-page">

    <h1 style="color: var(--color-gold); padding-left: 55px; padding-bottom: 20px;">
        Sign Up
    </h1>

    <form method="post" action="">

        <input
            type="text"
            name="username"
            placeholder="Name"
            autocomplete="username"
            required
        >

        <input
            type="email"
            name="email"
            placeholder="Email"
            autocomplete="email"
            required
        >

        <input
            type="password"
            name="password"
            placeholder="Password"
            autocomplete="new-password"
            required
        >

        <input
            type="password"
            name="confirm_password"
            placeholder="Confirm Password"
            autocomplete="new-password"
            required
        >

        <input type="submit" value="Create Account">

    </form>

    <?php if ($error_message !== ''): ?>
        <p style="color: var(--color-danger);">
            <?= htmlspecialchars($error_message, ENT_QUOTES, 'UTF-8') ?>
        </p>
    <?php endif; ?>

    <a href="auth/login.php">Login</a>

    <img src="assets/images/man.png" alt="Cinema Host" class="login-man">

</body>
</html>
