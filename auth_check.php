<?php
session_start();
$email = $_SESSION['email'] ?? 'guest@starcargo.com';

// Block anyone not logged in
if (!isset($_SESSION['employee_id'])) {
    header("Location: login.php");
    exit();
}
