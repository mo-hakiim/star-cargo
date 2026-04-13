<?php
include 'config.php';

$new_password = 'admin123'; // Set a new password
$hashed_password = password_hash($new_password, PASSWORD_DEFAULT);

$email = 'majid@gmail.com'; // Admin email

$stmt = $conn->prepare("UPDATE users SET password = ? WHERE email = ?");
$stmt->bind_param("ss", $hashed_password, $email);

if ($stmt->execute()) {
    echo "Password updated successfully. You can now login with email: $email and password: $new_password";
} else {
    echo "Failed to update password.";
}
?>