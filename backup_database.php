<?php
$host = "localhost";
$user = "root";
$pass = "";
$dbname = "star_cargo_db";

// Connect to database
$conn = new mysqli($host, $user, $pass, $dbname);
if ($conn->connect_error) {
    die("❌ Connection failed: " . $conn->connect_error);
}

// Set timezone & file
date_default_timezone_set("Africa/Mogadishu");
$backupFile = "backups/db_backup_" . date("Y-m-d_H-i-s") . ".sql";
$handle = fopen($backupFile, 'w');

// Get all tables
$tables = [];
$result = $conn->query("SHOW TABLES");
while ($row = $result->fetch_row()) {
    $tables[] = $row[0];
}

// Backup each table
foreach ($tables as $table) {
    // Create table structure
    $create = $conn->query("SHOW CREATE TABLE `$table`")->fetch_row()[1];
    fwrite($handle, "-- Table structure for `$table`\n");
    fwrite($handle, "DROP TABLE IF EXISTS `$table`;\n$create;\n\n");

    // Dump rows
    $rows = $conn->query("SELECT * FROM `$table`");
    if ($rows->num_rows > 0) {
        $columns = $rows->fetch_fields();
        fwrite($handle, "-- Data for table `$table`\n");

        foreach ($rows as $row) {
            $values = array_map(function ($value) use ($conn) {
                return isset($value) ? "'" . $conn->real_escape_string($value) . "'" : 'NULL';
            }, array_values($row));

            fwrite($handle, "INSERT INTO `$table` VALUES (" . implode(", ", $values) . ");\n");
        }
        fwrite($handle, "\n");
    }
}

fclose($handle);
$conn->close();

echo "<script>alert('✅ Backup created successfully.'); window.location='list_backups.php';</script>";
?>
