<?php
/**
 * Form Processing Script
 * Handles form submissions and saves data
 */

// Function to generate a random string
function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString;
}

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Sanitize and collect form data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars(strip_tags(trim($value)));
    }
    
    // Generate a unique filename for storing form data
    $filename = 'form_data_' . date('Y-m-d') . '_' . generateRandomString() . '.txt';
    
    // Save form data to file
    $dataToSave = "Form Submission - " . date('Y-m-d H:i:s') . "\n";
    foreach ($formData as $key => $value) {
        $dataToSave .= "$key: $value\n";
    }
    $dataToSave .= "------------------------\n\n";
    
    // Write to file
    if (file_put_contents($filename, $dataToSave, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to: $filename</p>";
        echo "<p><a href='?view=" . urlencode($filename) . "'>View saved data</a></p>";
    } else {
        echo "<h2>Error saving form data!</h2>";
    }
    
    // Display submitted data
    echo "<h3>Submitted Data:</h3><ul>";
    foreach ($formData as $key => $value) {
        echo "<li><strong>" . htmlspecialchars($key) . ":</strong> " . htmlspecialchars($value) . "</li>";
    }
    echo "</ul>";
    
} elseif (isset($_GET['view']) && !empty($_GET['view'])) {
    // View saved form data
    $filename = $_GET['view'];
    if (file_exists($filename) && strpos($filename, 'form_data_') === 0) {
        echo "<h2>Contents of $filename</h2>";
        echo "<pre>" . htmlspecialchars(file_get_contents($filename)) . "</pre>";
        echo "<p><a href='./'>Back to form</a></p>";
    } else {
        echo "<h2>File not found or invalid filename!</h2>";
        echo "<p><a href='./'>Back to form</a></p>";
    }
} else {
    // Display the form
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea, select { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="subject">Subject:</label>
                <input type="text" id="subject" name="subject" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <div class="form-group">
                <label for="department">Department:</label>
                <select id="department" name="department">
                    <option value="sales">Sales</option>
                    <option value="support">Support</option>
                    <option value="billing">Billing</option>
                    <option value="other">Other</option>
                </select>
            </div>
            
            <button type="submit">Submit Form</button>
        </form>
    </body>
    </html>
    <?php
}
?>