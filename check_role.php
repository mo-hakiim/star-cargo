<?php
 

function require_role($role) {
    if (!isset($_SESSION['employee_id']) || $_SESSION['role'] !== $role) {
        header("Location: unauthorized.php");
        exit();
    }
}
