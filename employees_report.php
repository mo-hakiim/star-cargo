<?php
include 'auth_check.php';
include 'config.php';

$employees_count = $conn->query("SELECT COUNT(*) AS total FROM users WHERE role != 'admin'")->fetch_assoc()['total'];
$employees_result = $conn->query("SELECT id, name, email, phone, salary_amount, role, created_at FROM users WHERE role != 'admin' ORDER BY name ASC");

include 'header.php';
include 'sidebar.php';
?>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Employees Report | STAR LOGISTIC & CARGO</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" type="image/x-icon" href="favicon.png">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <link rel="stylesheet" type="text/css" media="screen" href="assets/css/perfect-scrollbar.min.css">
    <link rel="stylesheet" type="text/css" media="screen" href="assets/css/style.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" />
    <style>
        .frontend-table th, .frontend-table td { border-bottom: 1px solid #e5e7eb; }
        .frontend-table { width: 100%; border-collapse: collapse; }
        .frontend-table th, .frontend-table td { padding: 0.75rem; text-align: left; }
        .print-content * { visibility: visible; }
        .no-print { display: block; }
        @media print { .no-print { display: none !important; } }
    </style>
</head>
<body class="bg-gray-100 dark:bg-gray-900">
    <div class="min-h-screen">
        <div class="frontend-container px-4 py-8 frontend-main-content">
            <div class="bg-white dark:bg-gray-800 rounded-xl shadow-md p-6 mb-6">
                <div class="text-center mb-6">
                    <h1 class="text-2xl font-bold dark:text-white">Employees Report</h1>
                    <p class="text-gray-500 dark:text-gray-300">A summary of all employees in the system.</p>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-1 gap-4 mb-6">
                    <div class="rounded-lg border border-gray-200 p-4 dark:border-gray-700 dark:bg-gray-900">
                        <p class="text-sm uppercase tracking-wide text-gray-500 dark:text-gray-400">Total Employees</p>
                        <p class="mt-2 text-3xl font-bold dark:text-white"><?= number_format($employees_count) ?></p>
                    </div>
                </div>

                <div class="flex justify-end gap-2 mb-4 no-print">
                    <button class="px-4 py-2 bg-green-600 text-white rounded-md hover:bg-green-700" onclick="printReport()"><i class="fas fa-print mr-2"></i>Print Report</button>
                </div>

                <div class="overflow-x-auto bg-white dark:bg-gray-800 rounded-lg shadow overflow-hidden">
                    <table class="frontend-table bg-white dark:bg-gray-800 text-gray-900 dark:text-gray-200">
                        <thead class="bg-gray-50 dark:bg-gray-900">
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Salary</th>
                                <th>Role</th>
                                <th>Created At</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200 dark:divide-gray-700">
                            <?php if ($employees_result && $employees_result->num_rows > 0): ?>
                                <?php while ($row = $employees_result->fetch_assoc()): ?>
                                    <tr>
                                        <td><?= htmlspecialchars($row['id']) ?></td>
                                        <td><?= htmlspecialchars($row['name']) ?></td>
                                        <td><?= htmlspecialchars($row['email']) ?></td>
                                        <td><?= htmlspecialchars($row['phone']) ?></td>
                                        <td><?= htmlspecialchars($row['salary_amount']) ?></td>
                                        <td><?= htmlspecialchars($row['role']) ?></td>
                                        <td><?= htmlspecialchars($row['created_at']) ?></td>
                                    </tr>
                                <?php endwhile; ?>
                            <?php else: ?>
                                <tr><td colspan="7" class="px-4 py-3 text-center text-gray-500 dark:text-gray-400">No employee data found.</td></tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <?php include 'footer.php'; ?>

    <script>
        function printReport() {
            window.print();
        }
    </script>
</body>
</html>
