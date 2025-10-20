<?php
// PHP Script to Connect to MySQL Database

// Database configuration
$host = 'localhost'; // Change this to your MySQL host
$username = 'your_username'; // Replace with your MySQL username
$password = 'your_password'; // Replace with your MySQL password
$database = 'your_database'; // Replace with your database name

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$host;dbname=$database", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected successfully to MySQL database!";
    
    // You can perform database operations here
    // Example: $result = $pdo->query("SELECT * FROM your_table");
    
} catch(PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage();
}

// Close the connection (optional as it will close automatically at the end of the script)
$pdo = null;
?>