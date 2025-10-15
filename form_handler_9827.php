<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, sanitizes data, and saves to a file
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect and sanitize form data
    $name = sanitizeInput($_POST["name"] ?? '');
    $email = sanitizeInput($_POST["email"] ?? '');
    $message = sanitizeInput($_POST["message"] ?? '');
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (!validateEmail($email)) {
        $errors[] = "Valid email is required";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Prepare data for saving
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Convert to JSON format
        $jsonString = json_encode($formData, JSON_PRETTY_PRINT);
        
        // Save to a file with timestamp
        $filename = "form_submissions_" . date('Y-m-d') . ".json";
        $filePath = __DIR__ . '/' . $filename;
        
        // Append to existing file or create new one
        if (file_exists($filePath)) {
            $existingData = file_get_contents($filePath);
            $allData = json_decode($existingData, true);
            if (!$allData) {
                $allData = [];
            }
            $allData[] = $formData;
            $jsonString = json_encode($allData, JSON_PRETTY_PRINT);
        } else {
            $jsonString = json_encode([$formData], JSON_PRETTY_PRINT);
        }
        
        // Write to file
        if (file_put_contents($filePath, $jsonString)) {
            echo "<h2>Form Submitted Successfully!</h2>";
            echo "<p>Thank you, <strong>" . htmlspecialchars($name) . "</strong>, for your message.</p>";
            echo "<p>We'll contact you at <strong>" . htmlspecialchars($email) . "</strong> soon.</p>";
        } else {
            echo "<h2>Error</h2>";
            echo "<p>There was an error saving your form data.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Form Submission Error</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>";
        echo "<a href='javascript:history.back()'>Go back and fix the errors</a>";
    }
} else {
    // Display the form if accessed directly
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>