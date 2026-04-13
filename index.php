<?php
include 'config.php';

// Handle AJAX form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['full_name'])) {
    // Escape inputs for security
    $name = $conn->real_escape_string(trim($_POST['full_name']));
    $email = $conn->real_escape_string(trim($_POST['email']));
    $message = $conn->real_escape_string(trim($_POST['message']));

    // Simple validation
    if (empty($name) || empty($email) || empty($message)) {
        echo 'error: All fields are required.';
        exit();
    }

    // Insert into database
    $sql = "INSERT INTO contact_messages (full_name, email, message) VALUES ('$name', '$email', '$message')";
    if ($conn->query($sql)) {
        echo 'success';
    } else {
        echo 'error: ' . $conn->error;
    }
    exit(); // Stop further output (important for AJAX)
}
?>

<!DOCTYPE html>
<html lang="en" class="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Star Logistics & Cargo Management</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        :root {
            --primary: #3b82f6;
            --primary-dark: #2563eb;
            --secondary: #10b981;
            --dark: #1f2937;
            --light: #f9fafb;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            overflow-x: hidden;
            scroll-behavior: smooth;
        }
        
        /* Modern Card Styles */
        .card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            overflow: hidden;
            position: relative;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        
        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }
        
        /* Enhanced Animations */
        .animate-fade-left {
            animation: fadeLeft 0.8s ease-out both;
        }
        
        .animate-fade-right {
            animation: fadeRight 0.8s ease-out both;
        }
        
        .animate-fade-up {
            animation: fadeUp 0.8s ease-out both;
        }
        
        .animate-delay-1 {
            animation-delay: 0.2s;
        }
        
        .animate-delay-2 {
            animation-delay: 0.4s;
        }
        
        .animate-delay-3 {
            animation-delay: 0.6s;
        }
        
        @keyframes fadeLeft {
            from { opacity: 0; transform: translateX(-40px); }
            to { opacity: 1; transform: translateX(0); }
        }
        
        @keyframes fadeRight {
            from { opacity: 0; transform: translateX(40px); }
            to { opacity: 1; transform: translateX(0); }
        }
        
        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        /* Floating animation */
        .float {
            animation: float 6s ease-in-out infinite;
        }
        
        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
            100% { transform: translateY(0px); }
        }
        
        /* Gradient text */
        .gradient-text {
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        
        /* Custom scrollbar */
        ::-webkit-scrollbar {
            width: 8px;
        }
        
        ::-webkit-scrollbar-track {
            background: #f1f1f1;
        }
        
        ::-webkit-scrollbar-thumb {
            background: var(--primary);
            border-radius: 10px;
        }
        
        ::-webkit-scrollbar-thumb:hover {
            background: var(--primary-dark);
        }
        
        /* Track section specific styles */
        #track-results {
            max-height: 70vh;
            overflow-y: auto;
        }
        
        /* Section styling */
        .section {
            padding: 80px 0;
        }
        
        /* Navbar active link indicator */
        .nav-link {
            position: relative;
        }
        
        .nav-link::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--primary);
            transition: width 0.3s ease;
        }
        
        .nav-link:hover::after,
        .nav-link.active::after {
            width: 100%;
        }
        
        /* Dark mode toggle */
        .toggle-checkbox:checked {
            right: 0;
            border-color: var(--primary);
        }
        
        .toggle-checkbox:checked + .toggle-label {
            background-color: var(--primary);
        }
        
        /* Responsive adjustments */
        @media (max-width: 768px) {
            .section {
                padding: 60px 0;
            }
        }
    </style>
</head>
<body class="bg-white dark:bg-gray-900 transition-colors duration-300">
    <!-- Navbar -->
    <nav class="bg-white dark:bg-gray-800 shadow-md fixed w-full z-50">
        <div class="container mx-auto px-6 py-3">
            <div class="flex items-center justify-between">
                <!-- Logo and Company Name -->
                <div class="flex items-center">
                    <div class="w-10 h-10 rounded-full bg-gradient-to-r from-blue-600 to-blue-400 flex items-center justify-center text-white font-bold text-xl mr-2">
                        <i class="fas fa-shipping-fast"></i>
                    </div>
                    <span class="text-xl font-bold text-gray-800 dark:text-white">STAR LOGISTICS</span>
                </div>
                
                <!-- Mobile menu button -->
                <div class="md:hidden flex items-center">
                    <button id="mobile-menu-button" class="text-gray-800 dark:text-white focus:outline-none">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                        </svg>
                    </button>
                </div>
                
                <!-- Desktop Menu -->
                <div class="hidden md:flex items-center space-x-8">
                    <a href="#home" class="nav-link text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">Home</a>
                    <a href="#services" class="nav-link text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">Services</a>
                    <a href="#track" class="nav-link text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">Track</a>
                    <a href="#about" class="nav-link text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">About</a>
                    <a href="#contact" class="nav-link text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">Contact</a>
                  <a href="login.php" class="inline-block px-6 py-2 border-2 border-blue-600 text-blue-600 font-medium text-sm leading-tight uppercase rounded-full hover:bg-black hover:bg-opacity-5 focus:outline-none focus:ring-0 transition duration-150 ease-in-out">
  Login
</a>
                    <div class="flex items-center">
                        <a href="https://wa.me/252636766494" target="_blank" class="text-green-500 hover:text-green-600 dark:hover:text-green-400 transition">
                            <i class="fab fa-whatsapp text-xl"></i>
                        </a>
                        <a href="#contact" class="ml-1 text-gray-600 dark:text-gray-300 hover:text-blue-600 dark:hover:text-blue-400 transition">
                            +252636766494
                        </a>
                    </div>     
                </div>
            </div>
            
            <!-- Mobile Menu -->
            <div id="mobile-menu" class="md:hidden hidden mt-4 pb-4">
                <a href="#home" class="block py-2 text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">Home</a>
                <a href="#services" class="block py-2 text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">Services</a>
                <a href="#track" class="block py-2 text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">Track</a>
                <a href="#about" class="block py-2 text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">About</a>
                <a href="#contact" class="block py-2 text-gray-800 dark:text-white hover:text-blue-600 dark:hover:text-blue-400 transition">Contact</a>
        <a href="login.php" class="inline-block px-6 py-2 border-2 border-blue-600 text-blue-600 font-medium text-sm leading-tight uppercase rounded-full hover:bg-black hover:bg-opacity-5 focus:outline-none focus:ring-0 transition duration-150 ease-in-out">
  Login
</a>
        
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section id="home" class="pt-24 pb-16 md:pt-32 md:pb-24 bg-gradient-to-r from-blue-50 to-indigo-50 dark:from-gray-800 dark:to-gray-900 section">
        <div class="container mx-auto px-6">
            <div class="flex flex-col md:flex-row items-center">
                <div class="md:w-1/2 mb-10 md:mb-0 animate-fade-left">
                    <h1 class="text-4xl md:text-5xl font-bold text-gray-800 dark:text-white mb-6">Local Logistics & <span class="gradient-text">Cargo</span> Solutions</h1>
                    <p class="text-lg text-gray-600 dark:text-gray-300 mb-8">Delivering excellence worldwide with our comprehensive logistics services. Fast, reliable, and secure shipping solutions for your business needs.</p>
                    <div class="flex flex-col sm:flex-row space-y-4 sm:space-y-0 sm:space-x-4">
                        <button id="track-btn" class="bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-md transition flex items-center justify-center shadow-lg hover:shadow-xl">
                            <i class="fas fa-search mr-2"></i> Track Shipment
                        </button>
                        <button id="hero-shipping-btn" class="bg-white hover:bg-gray-100 text-blue-600 border border-blue-600 px-6 py-3 rounded-md transition flex items-center justify-center dark:bg-gray-800 dark:hover:bg-gray-700 dark:text-white dark:border-gray-700 shadow-lg hover:shadow-xl">
                            <i class="fas fa-shipping-fast mr-2"></i> Ship Now
                        </button>
                    </div>
                </div>
                <div class="md:w-1/2 relative animate-fade-right">
                    <div class="relative h-80 md:h-96 w-full float">
                        <img src="images/hero2.jpg" alt="About us" class="w-full rounded-xl shadow-2xl object-cover h-full">
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    <!-- Stats Section -->
    <section class="py-12 bg-white dark:bg-gray-800">
        <div class="container mx-auto px-6">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-8">
                <!-- Stat 1 -->
                <div class="card p-6 text-center animate-fade-up">
                    <div class="gradient-text text-4xl font-bold mb-2">600+</div>
                    <div class="text-gray-600 dark:text-gray-300 font-medium">Monthly Shipments</div>
                </div>
                
                <!-- Stat 2 -->
                <div class="card p-6 text-center animate-fade-up animate-delay-1">
                    <div class="gradient-text text-4xl font-bold mb-2">30+</div>
                    <div class="text-gray-600 dark:text-gray-300 font-medium">Cities Covered</div>
                </div>
                
                <!-- Stat 3 -->
                <div class="card p-6 text-center animate-fade-up animate-delay-2">
                    <div class="gradient-text text-4xl font-bold mb-2">99.7%</div>
                    <div class="text-gray-600 dark:text-gray-300 font-medium">On-Time Delivery</div>
                </div>
                
                <!-- Stat 4 -->
                <div class="card p-6 text-center animate-fade-up animate-delay-3">
                    <div class="gradient-text text-4xl font-bold mb-2">24/7</div>
                    <div class="text-gray-600 dark:text-gray-300 font-medium">Customer Support</div>
                </div>
            </div>
        </div>
    </section>

    <!-- Track Section -->
   <?php
// Database configuration
$host = 'localhost';
$db    = 'star_cargo_db';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

$pdo = null;
$message = '';
$shipmentData = null;

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (\PDOException $e) {
    $message = 'Database connection failed: ' . $e->getMessage();
}

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['shipment_id']) && $pdo) {
    $shipmentId = trim($_POST['shipment_id']);

    if (empty($shipmentId)) {
        $message = 'Please enter a shipment ID.';
    } else {
        try {
            $stmt = $pdo->prepare("SELECT * FROM shipments WHERE id = :shipment_id");
            $stmt->execute(['shipment_id' => $shipmentId]);
            $shipmentData = $stmt->fetch();

            if (!$shipmentData) {
                $message = 'Shipment not found with ID: ' . htmlspecialchars($shipmentId);
            }
        } catch (\PDOException $e) {
            $message = 'Database query failed: ' . $e->getMessage();
        }
    }
}
?>

<!-- Track Section HTML -->
<section id="track" class="py-16 bg-gray-50 dark:bg-gray-900 section">
    <div class="container mx-auto px-6">
        <div class="w-full max-w-2xl mx-auto card p-6 md:p-10 animate-fade-up">
            <h2 class="text-3xl md:text-4xl font-extrabold text-gray-800 dark:text-white text-center mb-8">
                Track Your Shipment
            </h2>

            <form method="POST" action="#track" class="flex flex-col sm:flex-row gap-4 mb-8">
                <div class="relative flex-grow">
                    <input
                        type="text"
                        name="shipment_id"
                        placeholder="Enter Shipment ID (e.g., SLC23168735)"
                        class="w-full pl-12 pr-4 py-3 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 text-gray-700 dark:bg-gray-700 dark:text-gray-200 placeholder-gray-400 dark:placeholder-gray-500 transition duration-200"
                        value="<?php echo htmlspecialchars($_POST['shipment_id'] ?? ''); ?>"
                    />
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                        <i class="fas fa-barcode text-gray-400 dark:text-gray-500"></i>
                    </div>
                </div>
                <button
                    type="submit"
                    class="px-8 py-3 bg-gradient-to-r from-blue-600 to-blue-400 text-white font-semibold rounded-lg shadow-md hover:shadow-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 focus:ring-offset-gray-50 dark:focus:ring-offset-gray-800 transition duration-300 ease-in-out flex items-center justify-center gap-2"
                >
                    <i class="fas fa-search"></i> Track
                </button>
            </form>

            <?php if (!empty($message)): ?>
                <div id="messageArea" class="bg-red-100 dark:bg-red-900 border border-red-400 dark:border-red-700 text-red-700 dark:text-red-300 px-4 py-3 rounded-lg relative mb-6" role="alert">
                    <strong class="font-bold">Error!</strong>
                    <span class="block sm:inline" id="messageText"><?php echo htmlspecialchars($message); ?></span>
                </div>
            <?php endif; ?>

            <?php if (isset($shipmentData) && $shipmentData): ?>
                <div id="track-results" class="mt-8 pt-6 border-t border-gray-200 dark:border-gray-700 animate-fade-up">
                    <p class="text-lg text-gray-700 dark:text-gray-300 mb-6 text-center">
                        <strong class="text-gray-900 dark:text-white">Shipment ID:</strong>
                        <span class="font-mono bg-gray-100 dark:bg-gray-700 px-3 py-1 rounded-md text-blue-600 dark:text-blue-300 text-xl inline-block mt-2">
                            <?php echo htmlspecialchars($shipmentData['id'] ?? 'N/A'); ?>
                        </span>
                    </p>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                        <div class="card p-5">
                            <h3 class="text-xl font-semibold text-blue-800 dark:text-blue-300 mb-3 border-b border-blue-200 dark:border-blue-700 pb-2 flex items-center gap-2">
                                <i class="fas fa-user-circle text-blue-600 dark:text-blue-400"></i> Sender Details
                            </h3>
                            <p class="text-gray-700 dark:text-gray-300 mb-2"><strong class="text-gray-900 dark:text-white">Name:</strong> <?php echo htmlspecialchars($shipmentData['sender_name'] ?? 'N/A'); ?></p>
                            <p class="text-gray-700 dark:text-gray-300 mb-2"><strong class="text-gray-900 dark:text-white">Phone:</strong> <?php echo htmlspecialchars($shipmentData['sender_phone'] ?? 'N/A'); ?></p>
                            <p class="text-gray-700 dark:text-gray-300"><strong class="text-gray-900 dark:text-white">City:</strong> <?php echo htmlspecialchars($shipmentData['sender_city_name'] ?? 'N/A'); ?></p>
                        </div>

                        <div class="card p-5">
                            <h3 class="text-xl font-semibold text-green-800 dark:text-green-300 mb-3 border-b border-green-200 dark:border-green-700 pb-2 flex items-center gap-2">
                                <i class="fas fa-user-check text-green-600 dark:text-green-400"></i> Receiver Details
                            </h3>
                            <p class="text-gray-700 dark:text-gray-300 mb-2"><strong class="text-gray-900 dark:text-white">Name:</strong> <?php echo htmlspecialchars($shipmentData['receiver_name'] ?? 'N/A'); ?></p>
                            <p class="text-gray-700 dark:text-gray-300 mb-2"><strong class="text-gray-900 dark:text-white">Phone:</strong> <?php echo htmlspecialchars($shipmentData['receiver_phone'] ?? 'N/A'); ?></p>
                            <p class="text-700 dark:text-gray-300"><strong class="text-gray-900 dark:text-white">City:</strong> <?php echo htmlspecialchars($shipmentData['receiver_city_name'] ?? 'N/A'); ?></p>
                        </div>
                    </div>

                    <div class="card p-5">
                        <h3 class="text-xl font-semibold text-gray-800 dark:text-white mb-3 border-b border-gray-300 dark:border-gray-600 pb-2 flex items-center gap-2">
                            <i class="fas fa-clipboard-list text-gray-600 dark:text-gray-400"></i> Shipment Overview
                        </h3>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 text-gray-700 dark:text-gray-300">
                            <div class="flex items-center"><i class="fas fa-tag mr-2 text-blue-500"></i><p><strong class="text-gray-900 dark:text-white">Goods Type:</strong> <?php echo htmlspecialchars($shipmentData['goods_type'] ?? 'N/A'); ?></p></div>
                            <div class="flex items-center"><i class="fas fa-dollar-sign mr-2 text-green-500"></i><p><strong class="text-gray-900 dark:text-white">Price:</strong> <?php echo htmlspecialchars($shipmentData['price'] ? '$' . number_format((float)$shipmentData['price'], 2) : 'N/A'); ?></p></div>
                            <div class="flex items-center">
                                <i class="fas fa-info-circle mr-2 text-purple-500"></i>
                                <p><strong class="text-gray-900 dark:text-white">Status:</strong>
                                    <?php
                                    $status = htmlspecialchars($shipmentData['status'] ?? 'N/A');
                                    $statusClass = '';
                                    switch (strtolower($status)) {
                                        case 'process':
                                            $statusClass = 'bg-yellow-100 text-yellow-800 dark:bg-yellow-900/30 dark:text-yellow-300';
                                            break;
                                        case 'delivered':
                                            $statusClass = 'bg-blue-100 text-blue-800 dark:bg-blue-900/30 dark:text-blue-300';
                                            break;
                                        case 'completed':
                                            $statusClass = 'bg-green-100 text-green-800 dark:bg-green-900/30 dark:text-green-300';
                                            break;
                                        default:
                                            $statusClass = 'bg-gray-100 text-gray-800 dark:bg-gray-600 dark:text-gray-200';
                                            break;
                                    }
                                    echo '<span class="px-2 py-1 rounded-full text-sm font-medium ' . $statusClass . '">' . $status . '</span>';
                                    ?>
                                </p>
                            </div>
                            <div class="flex items-center"><i class="fas fa-calendar-alt mr-2 text-indigo-500"></i><p><strong class="text-gray-900 dark:text-white">Created At:</strong> <?php echo htmlspecialchars($shipmentData['created_at'] ?? 'N/A'); ?></p></div>
                            <div class="flex items-center"><i class="fas fa-sync-alt mr-2 text-orange-500"></i><p><strong class="text-gray-900 dark:text-white">Updated At:</strong> <?php echo htmlspecialchars($shipmentData['updated_at'] ?? 'N/A'); ?></p></div>
                            <div class="col-span-full flex items-center"><i class="fas fa-hashtag mr-2 text-red-500"></i><p><strong class="text-gray-900 dark:text-white">Reference Number:</strong> <?php echo htmlspecialchars($shipmentData['number'] ?? 'N/A'); ?></p></div>
                        </div>
                    </div>
                </div>
            <?php endif; ?>
        </div>
    </div>
</section>

    <!-- Services Section -->
    <section id="services" class="py-16 bg-white dark:bg-gray-800 section">
        <div class="container mx-auto px-6">
            <div class="text-center mb-12 animate-fade-up">
                <h2 class="text-3xl font-bold text-gray-800 dark:text-white mb-4">Our Services</h2>
                <p class="text-gray-600 dark:text-gray-300 max-w-2xl mx-auto">Comprehensive logistics solutions tailored to meet your business needs.</p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-3 gap-8 max-w-6xl mx-auto">
                <!-- Service 1 -->
                <div class="card p-8 animate-fade-left">
                    <div class="w-16 h-16 bg-gradient-to-r from-blue-100 to-blue-50 dark:from-blue-900/20 dark:to-blue-800/20 rounded-full flex items-center justify-center text-blue-600 dark:text-blue-400 mb-6 mx-auto">
                        <i class="fas fa-shipping-fast text-2xl"></i>
                    </div>
                    <h3 class="text-xl font-semibold text-gray-800 dark:text-white mb-3 text-center">Express Delivery</h3>
                    <p class="text-gray-600 dark:text-gray-300 text-center">Fast and reliable express shipping services for time-sensitive packages.</p>
                </div>
                
                <!-- Service 2 -->
                <div class="card p-8 animate-fade-up">
                    <div class="w-16 h-16 bg-gradient-to-r from-blue-100 to-blue-50 dark:from-blue-900/20 dark:to-blue-800/20 rounded-full flex items-center justify-center text-blue-600 dark:text-blue-400 mb-6 mx-auto">
                        <i class="fas fa-globe text-2xl"></i>
                    </div>
                    <h3 class="text-xl font-semibold text-gray-800 dark:text-white mb-3 text-center">Local Shipping</h3>
                    <p class="text-gray-600 dark:text-gray-300 text-center">Global logistics network with customs clearance expertise.</p>
                </div>
                
                <!-- Service 3 -->
                <div class="card p-8 animate-fade-right">
                    <div class="w-16 h-16 bg-gradient-to-r from-blue-100 to-blue-50 dark:from-blue-900/20 dark:to-blue-800/20 rounded-full flex items-center justify-center text-blue-600 dark:text-blue-400 mb-6 mx-auto">
                        <i class="fas fa-boxes text-2xl"></i>
                    </div>
                    <h3 class="text-xl font-semibold text-gray-800 dark:text-white mb-3 text-center">Freight Services</h3>
                    <p class="text-gray-600 dark:text-gray-300 text-center">Cost-effective solutions for large volume shipments.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- How It Works Section -->
    <section class="py-16 bg-gray-50 dark:bg-gray-900 section">
        <div class="container mx-auto px-6">
            <div class="text-center mb-12 animate-fade-up">
                <h2 class="text-3xl font-bold text-gray-800 dark:text-white mb-4">How It Works</h2>
                <p class="text-gray-600 dark:text-gray-300 max-w-2xl mx-auto">Simple steps to get your shipment delivered anywhere in the world.</p>
            </div>
            
            <div class="flex flex-col md:flex-row items-center">
                <div class="md:w-1/2 mb-10 md:mb-0 animate-fade-left">
                    <div class="space-y-8">
                        <div class="flex">
                            <div class="flex-shrink-0">
                                <div class="flex items-center justify-center w-12 h-12 rounded-full bg-gradient-to-r from-blue-600 to-blue-400 text-white font-bold text-xl">1</div>
                            </div>
                            <div class="ml-4">
                                <h3 class="text-xl font-semibold text-gray-800 dark:text-white">Request a Quote</h3>
                                <p class="text-gray-600 dark:text-gray-300 mt-1">Fill out our simple form with your shipment details to get an instant quote.</p>
                            </div>
                        </div>
                        
                        <div class="flex">
                            <div class="flex-shrink-0">
                                <div class="flex items-center justify-center w-12 h-12 rounded-full bg-gradient-to-r from-blue-600 to-blue-400 text-white font-bold text-xl">2</div>
                            </div>
                            <div class="ml-4">
                                <h3 class="text-xl font-semibold text-gray-800 dark:text-white">Schedule Pickup</h3>
                                <p class="text-gray-600 dark:text-gray-300 mt-1">Choose a convenient time for us to pick up your package from your location.</p>
                            </div>
                        </div>
                        
                        <div class="flex">
                            <div class="flex-shrink-0">
                                <div class="flex items-center justify-center w-12 h-12 rounded-full bg-gradient-to-r from-blue-600 to-blue-400 text-white font-bold text-xl">3</div>
                            </div>
                            <div class="ml-4">
                                <h3 class="text-xl font-semibold text-gray-800 dark:text-white">Package Processing</h3>
                                <p class="text-gray-600 dark:text-gray-300 mt-1">We carefully process and prepare your shipment for transportation.</p>
                            </div>
                        </div>
                        
                        <div class="flex">
                            <div class="flex-shrink-0">
                                <div class="flex items-center justify-center w-12 h-12 rounded-full bg-gradient-to-r from-blue-600 to-blue-400 text-white font-bold text-xl">4</div>
                            </div>
                            <div class="ml-4">
                                <h3 class="text-xl font-semibold text-gray-800 dark:text-white">In Transit</h3>
                                <p class="text-gray-600 dark:text-gray-300 mt-1">Your package is on its way with real-time tracking updates available.</p>
                            </div>
                        </div>
                        
                        <div class="flex">
                            <div class="flex-shrink-0">
                                <div class="flex items-center justify-center w-12 h-12 rounded-full bg-gradient-to-r from-blue-600 to-blue-400 text-white font-bold text-xl">5</div>
                            </div>
                            <div class="ml-4">
                                <h3 class="text-xl font-semibold text-gray-800 dark:text-white">Delivery</h3>
                                <p class="text-gray-600 dark:text-gray-300 mt-1">Your package arrives safely at its destination on time, every time.</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="md:w-1/2 animate-fade-right">
                    <img src="https://images.unsplash.com/photo-1556740738-b6a63e27c4df?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80" alt="How it works" class="w-full rounded-xl shadow-xl float">
                </div>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="py-16 bg-gradient-to-r from-blue-50 to-indigo-50 dark:from-gray-800 dark:to-gray-900 section">
        <div class="container mx-auto px-6">
            <div class="flex flex-col md:flex-row items-center">
                <div class="md:w-1/2 mb-10 md:mb-0 animate-fade-left">
                    <img src="images/about4.jpg" alt="About us" class="w-full rounded-xl shadow-xl">
                </div>
                <div class="md:w-1/2 md:pl-12 animate-fade-right">
                    <h2 class="text-3xl font-bold mb-6 text-gray-800 dark:text-white">
                        <span class="gradient-text">About Star Logistics</span>
                    </h2>
                    <p class="mb-4 text-gray-600 dark:text-gray-300">Founded in 2010, Star Logistics has grown from a regional courier service to a global logistics powerhouse, serving clients in over 120 countries.</p>
                    <p class="mb-4 text-gray-600 dark:text-gray-300">Our mission is to connect businesses and individuals through reliable, efficient, and innovative logistics solutions that exceed expectations.</p>
                    <p class="mb-6 text-gray-600 dark:text-gray-300">With a team of over 2,000 dedicated professionals and a fleet of more than 500 vehicles, we're committed to delivering excellence in every shipment.</p>
                    
                    <div class="space-y-4">
                        <div class="flex items-start">
                            <div class="flex-shrink-0 mt-1 text-blue-600 dark:text-blue-400">
                                <i class="fas fa-check-circle"></i>
                            </div>
                            <div class="ml-3">
                                <p class="font-medium text-gray-700 dark:text-gray-300">ISO 9001 Certified Quality Management</p>
                            </div>
                        </div>
                        <div class="flex items-start">
                            <div class="flex-shrink-0 mt-1 text-blue-600 dark:text-blue-400">
                                <i class="fas fa-check-circle"></i>
                            </div>
                            <div class="ml-3">
                                <p class="font-medium text-gray-700 dark:text-gray-300">24/7 Customer Support in 15 Languages</p>
                            </div>
                        </div>
                        <div class="flex items-start">
                            <div class="flex-shrink-0 mt-1 text-blue-600 dark:text-blue-400">
                                <i class="fas fa-check-circle"></i>
                            </div>
                            <div class="ml-3">
                                <p class="font-medium text-gray-700 dark:text-gray-300">Advanced Tracking Technology</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="py-16 bg-white dark:bg-gray-800 section">
        <div class="container mx-auto px-6">
            <div class="text-center mb-12 animate-fade-up">
                <h2 class="text-3xl font-bold text-gray-800 dark:text-white mb-4">Contact Us</h2>
                <p class="text-gray-600 dark:text-gray-300 max-w-2xl mx-auto">Have questions? Get in touch with our team today.</p>
            </div>
            
            <div class="flex flex-col lg:flex-row gap-8 max-w-6xl mx-auto">
                <!-- Contact Form -->
                <div class="lg:w-1/2 card p-8 animate-fade-left">
                    <form id="contact-form" method="POST">
                        <div class="mb-6">
                            <label for="name" class="block text-gray-700 dark:text-gray-300 mb-2 font-medium">Full Name</label>
                            <input type="text" id="name" name="full_name" required
                                class="w-full px-4 py-3 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:text-white transition duration-200">
                        </div>

                        <div class="mb-6">
                            <label for="email" class="block text-gray-700 dark:text-gray-300 mb-2 font-medium">Email Address</label>
                            <input type="email" id="email" name="email" required
                                class="w-full px-4 py-3 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:text-white transition duration-200">
                        </div>

                        <div class="mb-6">
                            <label for="message" class="block text-gray-700 dark:text-gray-300 mb-2 font-medium">Message</label>
                            <textarea id="message" name="message" rows="5" required
                                class="w-full px-4 py-3 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 dark:bg-gray-700 dark:text-white transition duration-200"></textarea>
                        </div>

                        <button type="submit"
                            class="w-full bg-gradient-to-r from-blue-600 to-blue-400 hover:from-blue-700 hover:to-blue-500 text-white font-medium py-3 px-6 rounded-lg transition duration-300 shadow-lg hover:shadow-xl">
                            Send Message
                        </button>
                    </form>
                </div>
                
                <!-- Contact Info -->
                <div class="lg:w-1/2 card p-8 animate-fade-right">
                    <div class="space-y-6">
                        <h3 class="text-2xl font-bold text-gray-800 dark:text-white mb-6">Contact Information</h3>
                        
                        <div class="flex items-start">
                            <div class="text-blue-600 dark:text-blue-400 mr-4 mt-1 text-xl">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <div>
                                <h4 class="font-semibold text-gray-800 dark:text-white mb-1">Office Address</h4>
                                <p class="text-gray-600 dark:text-gray-300">Down town near ali matan</p>
                                <p class="text-gray-600 dark:text-gray-300">Hargeisa, Somaliland</p>
                            </div>
                        </div>
                        
                        <div class="flex items-start">
                            <div class="text-blue-600 dark:text-blue-400 mr-4 mt-1 text-xl">
                                <i class="fas fa-phone-alt"></i>
                            </div>
                            <div>
                                <h4 class="font-semibold text-gray-800 dark:text-white mb-1">Phone Number</h4>
                                <p class="text-gray-600 dark:text-gray-300">+252 48 848 4848</p>
                                <p class="text-gray-600 dark:text-gray-300">+252 67 208 1215 (WhatsApp)</p>
                            </div>
                        </div>
                        
                        <div class="flex items-start">
                            <div class="text-blue-600 dark:text-blue-400 mr-4 mt-1 text-xl">
                                <i class="fas fa-envelope"></i>
                            </div>
                            <div>
                                <h4 class="font-semibold text-gray-800 dark:text-white mb-1">Email Address</h4>
                                <p class="text-gray-600 dark:text-gray-300">info@starlogistics.com</p>
                                <p class="text-gray-600 dark:text-gray-300">support@starlogistics.com</p>
                            </div>
                        </div>
                        
                        <div class="pt-6 border-t border-gray-200 dark:border-gray-700">
                            <h4 class="font-semibold text-gray-800 dark:text-white mb-3">Business Hours</h4>
                            <p class="text-gray-600 dark:text-gray-400">Mon-Fri: 8AM - 8PM</p>
                            <p class="text-gray-600 dark:text-gray-400">Sat: 9AM - 6PM</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-gray-800 text-white py-12 animate-fade-up">
        <div class="container mx-auto px-6">
            <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
                <div>
                    <div class="flex items-center mb-4">
                        <div class="w-10 h-10 rounded-full bg-gradient-to-r from-blue-600 to-blue-400 flex items-center justify-center text-white font-bold text-xl mr-2">
                            <i class="fas fa-shipping-fast"></i>
                        </div>
                        <span class="text-xl font-bold">Star Logistics</span>
                    </div>
                    <p class="text-gray-400 mb-4">Delivering excellence worldwide with our comprehensive logistics services.</p>
                    <div class="flex space-x-4">
                        <a href="#" class="text-gray-400 hover:text-white transition">
                            <i class="fab fa-facebook-f"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-white transition">
                            <i class="fab fa-twitter"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-white transition">
                            <i class="fab fa-linkedin-in"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-white transition">
                            <i class="fab fa-instagram"></i>
                        </a>
                    </div>
                </div>
                
                <div>
                    <h4 class="text-lg font-semibold mb-4">Quick Links</h4>
                    <ul class="space-y-2">
                        <li><a href="#home" class="text-gray-400 hover:text-white transition">Home</a></li>
                        <li><a href="#services" class="text-gray-400 hover:text-white transition">Services</a></li>
                        <li><a href="#track" class="text-gray-400 hover:text-white transition">Track Shipment</a></li>
                        <li><a href="#about" class="text-gray-400 hover:text-white transition">About Us</a></li>
                        <li><a href="#contact" class="text-gray-400 hover:text-white transition">Contact</a></li>
                    </ul>
                </div>
                
                <div>
                    <h4 class="text-lg font-semibold mb-4">Services</h4>
                    <ul class="space-y-2">
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Express Delivery</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Warehousing</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Local Shipping</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Freight Services</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Customs Clearance</a></li>
                    </ul>
                </div>
                
                <div>
                    <h4 class="text-lg font-semibold mb-4">Newsletter</h4>
                    <p class="text-gray-400 mb-4">Subscribe to our newsletter for the latest updates and offers.</p>
                    <form class="flex">
                        <input type="email" placeholder="Your email" class="px-4 py-2 rounded-l-md focus:outline-none text-gray-800 w-full">
                        <button type="submit" class="bg-blue-600 hover:bg-blue-700 px-4 py-2 rounded-r-md transition">
                            <i class="fas fa-paper-plane"></i>
                        </button>
                    </form>
                </div>
            </div>
            
            <div class="border-t border-gray-700 mt-8 pt-8 flex flex-col md:flex-row justify-between items-center">
                <p class="text-gray-400 mb-4 md:mb-0">© 2023 Star Logistics. All rights reserved.</p>
                <div class="flex space-x-6">
                    <a href="#" class="text-gray-400 hover:text-white transition">Privacy Policy</a>
                    <a href="#" class="text-gray-400 hover:text-white transition">Terms of Service</a>
                    <a href="#" class="text-gray-400 hover:text-white transition">Sitemap</a>
                </div>
            </div>
        </div>
    </footer>

    <script>
        // Mobile Menu Toggle
        const mobileMenuButton = document.getElementById('mobile-menu-button');
        const mobileMenu = document.getElementById('mobile-menu');
        
        mobileMenuButton.addEventListener('click', function() {
            mobileMenu.classList.toggle('hidden');
        });
        
        // Smooth scrolling for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                e.preventDefault();
                
                // Don't scroll for track section if we're already there
                if(this.getAttribute('href') === '#track' && window.location.hash === '#track') {
                    return;
                }
                
                const targetId = this.getAttribute('href');
                const targetElement = document.querySelector(targetId);
                
                if(targetElement) {
                    // Close mobile menu if open
                    if(!mobileMenu.classList.contains('hidden')) {
                        mobileMenu.classList.add('hidden');
                    }
                    
                    // Scroll to target
                    window.scrollTo({
                        top: targetElement.offsetTop - 80,
                        behavior: 'smooth'
                    });
                    
                    // Update URL without triggering scroll
                    if(history.pushState) {
                        history.pushState(null, null, targetId);
                    } else {
                        window.location.hash = targetId;
                    }
                }
            });
        });
        
        // Track button functionality
        const trackBtn = document.getElementById('track-btn');
        trackBtn.addEventListener('click', function() {
            const trackSection = document.getElementById('track');
            const trackingInput = document.querySelector('#track input[name="shipment_id"]');
            
            // Scroll to track section
            window.scrollTo({
                top: trackSection.offsetTop - 80,
                behavior: 'smooth'
            });
            
            // Focus on input field
            setTimeout(() => {
                trackingInput.focus();
            }, 500);
        });
        
        // Highlight active nav link on scroll
        const sections = document.querySelectorAll('section');
        const navLinks = document.querySelectorAll('.nav-link');
        
        function highlightNavLink() {
            let current = '';
            
            sections.forEach(section => {
                const sectionTop = section.offsetTop;
                const sectionHeight = section.clientHeight;
                
                if(pageYOffset >= (sectionTop - 100)) {
                    current = section.getAttribute('id');
                }
            });
            
            navLinks.forEach(link => {
                link.classList.remove('active');
                if(link.getAttribute('href') === `#${current}`) {
                    link.classList.add('active');
                }
            });
        }
        
        window.addEventListener('scroll', highlightNavLink);
        highlightNavLink(); // Run once on page load
        
        // Contact form submission
        const contactForm = document.getElementById('contact-form');
        
        contactForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(contactForm);
            const submitBtn = contactForm.querySelector('button[type="submit"]');
            const originalBtnText = submitBtn.innerHTML;
            
            // Show loading state
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin mr-2"></i> Sending...';
            submitBtn.disabled = true;
            
            // AJAX submission
            fetch('', {
                method: 'POST',
                body: formData
            })
            .then(response => response.text())
            .then(data => {
                if(data === 'success') {
                    Swal.fire({
                        icon: 'success',
                        title: 'Message Sent!',
                        text: 'We have received your message and will get back to you soon.',
                        confirmButtonText: 'OK'
                    });
                    contactForm.reset();
                } else {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: data.replace('error: ', ''),
                        confirmButtonText: 'OK'
                    });
                }
            })
            .catch(error => {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'An error occurred while sending your message. Please try again.',
                    confirmButtonText: 'OK'
                });
            })
            .finally(() => {
                submitBtn.innerHTML = originalBtnText;
                submitBtn.disabled = false;
            });
        });
        
        // Animation on scroll
        function animateOnScroll() {
            const elements = document.querySelectorAll('.animate-fade-up, .animate-fade-left, .animate-fade-right');
            
            elements.forEach(element => {
                const elementPosition = element.getBoundingClientRect().top;
                const screenPosition = window.innerHeight / 1.3;
                
                if(elementPosition < screenPosition) {
                    element.style.opacity = '1';
                    element.style.transform = 'translate(0)';
                }
            });
        }
        
        window.addEventListener('scroll', animateOnScroll);
        animateOnScroll(); // Run once on page load
    </script>
</body>
</html>