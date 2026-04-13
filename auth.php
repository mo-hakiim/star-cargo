<?php
session_start();
include 'config.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $email = $_POST['email'];
    $password = $_POST['password'];

    $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 1) {
        $user = $result->fetch_assoc();

        if (password_verify($password, $user['password'])) {
            $_SESSION['employee_id'] = $user['id'];
            $_SESSION['employee_name'] = $user['name'];
            $_SESSION['employee_email'] = $user['email'];  // <--- Add this line
            $_SESSION['role'] = $user['role'];

              $_SESSION['welcome_message'] = "mr, " . $user['name'] . "!";
            // Redirect based on role (example)
            header("Location: adminpanel.php");
            exit();
        } else {
            $_SESSION['error'] = "Invalid password.";
        }
    } else {
        $_SESSION['error'] = "No user found.";
    }

    header("Location: login.php");
    exit();
}
?>
