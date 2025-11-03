<?php
/**
 * PHP Script to Connect to MySQL Database
 * This script demonstrates various methods to connect to a MySQL database
 */

// Method 1: Using MySQLi (Procedural)
function connectWithMySQLiProcedural($servername, $username, $password, $database) {
    // Create connection
    $conn = mysqli_connect($servername, $username, $password, $database);
    
    // Check connection
    if (!$conn) {
        die("Connection failed: " . mysqli_connect_error());
    }
    echo "Connected successfully using MySQLi (Procedural)\n";
    mysqli_close($conn);
}

// Method 2: Using MySQLi (Object-Oriented)
function connectWithMySQLiOOP($servername, $username, $password, $database) {
    $conn = new mysqli($servername, $username, $password, $database);
    
    // Check connection
    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }
    echo "Connected successfully using MySQLi (Object-Oriented)\n";
    $conn->close();
}

// Method 3: Using PDO
function connectWithPDO($servername, $username, $password, $database) {
    try {
        $dsn = "mysql:host=$servername;dbname=$database";
        $pdo = new PDO($dsn, $username, $password);
        // Set the PDO error mode to exception
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        echo "Connected successfully using PDO\n";
    } catch(PDOException $e) {
        die("Connection failed: " . $e->getMessage());
    }
}

// Database configuration - replace with your actual database credentials
$servername = "localhost";
$username = "your_username";
$password = "your_password";
$database = "your_database_name";

// Uncomment the method you want to use:
// connectWithMySQLiProcedural($servername, $username, $password, $database);
// connectWithMySQLiOOP($servername, $username, $password, $database);
// connectWithPDO($servername, $username, $password, $database);

echo "MySQL connection script created successfully!\n";
echo "Note: Update the database credentials before using this script.\n";
?>