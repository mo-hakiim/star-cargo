<?php
session_start();
include 'config.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $email = $_POST['email'];

    // Check if user exists
    $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 1) {
        $token = bin2hex(random_bytes(32));
        $expires = date("Y-m-d H:i:s", strtotime("+30 minutes"));

        // Save the token in DB (you can add a 'reset_token' and 'expires_at' column to the employee table)
        $update = $conn->prepare("UPDATE users SET reset_token = ?, token_expires = ? WHERE email = ?");
        $update->bind_param("sss", $token, $expires, $email);
        $update->execute();

        $resetLink = "http://localhost:81/star_cargo/reset_password.php?token=$token";
        // For now, simulate by showing the link
        $_SESSION['reset_message'] = "Reset link: <a href='$resetLink' class='underline'>$resetLink</a>";
    } else {
        $_SESSION['reset_message'] = "No account found with that email.";
    }

    header("Location: forgot_password.php");
    exit();
}
