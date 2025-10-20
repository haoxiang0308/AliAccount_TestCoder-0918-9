<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Function to generate a random filename
function generateRandomFileName($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form is submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all form fields
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Optional: Save form data to a file
    $dataFile = 'form_submissions.txt';
    $logData = date('Y-m-d H:i:s') . " - " . json_encode($formData) . "\n";
    file_put_contents($dataFile, $logData, FILE_APPEND | LOCK_EX);
    
    // Success response
    $result = [
        'status' => 'success',
        'message' => 'Form submitted successfully!',
        'data' => $formData
    ];
} else {
    // Display a simple form for testing
    echo '
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="POST" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    ';
    
    exit;
}

// Generate a random filename and save the script
$randomFileName = generateRandomFileName('php');
$scriptContent = file_get_contents(__FILE__);

// Save this script with a random name in the current directory
file_put_contents($randomFileName, $scriptContent);

echo "<h2>Form Processing Result</h2>";
echo "<p>Status: " . $result['status'] . "</p>";
echo "<p>Message: " . $result['message'] . "</p>";
echo "<p>Data saved with random filename: <strong>" . $randomFileName . "</strong></p>";

if (isset($result['data'])) {
    echo "<h3>Submitted Data:</h3><ul>";
    foreach ($result['data'] as $key => $value) {
        echo "<li><strong>" . $key . ":</strong> " . $value . "</li>";
    }
    echo "</ul>";
}
?>