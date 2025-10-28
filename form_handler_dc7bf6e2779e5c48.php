<?php
// Form processing script
// This script handles form submission, validates input, and processes the data

// Set content type to HTML
header("Content-Type: text/html; charset=utf-8");

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted using POST method
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Initialize variables for form fields
    $name = $email = $message = "";
    $nameErr = $emailErr = "";
    $isValid = true;
    
    // Process name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $isValid = false;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $isValid = false;
        }
    }
    
    // Process email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $isValid = false;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $isValid = false;
        }
    }
    
    // Process message field
    if (empty($_POST["message"])) {
        $message = "";
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If all validations pass, save the form data
    if ($isValid) {
        // Create a string with the form data
        $formData = "Name: " . $name . "\n";
        $formData .= "Email: " . $email . "\n";
        $formData .= "Message: " . $message . "\n";
        $formData .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $formData .= "-------------------------\n";
        
        // Define the file path to save the form data
        $filename = "form_submissions_" . date("Y-m") . ".txt";
        $filepath = __DIR__ . "/" . $filename;
        
        // Append the form data to the file
        file_put_contents($filepath, $formData, FILE_APPEND | LOCK_EX);
        
        // Success message
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Result</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .success { color: green; }
                .error { color: red; }
                .form-data { background-color: #f9f9f9; padding: 15px; border-left: 4px solid #007cba; margin: 20px 0; }
            </style>
        </head>
        <body>
            <div class=\"container\">
                <h2>Form Submission Successful</h2>
                <p class=\"success\">Thank you, <strong>" . $name . "</strong>! Your form has been submitted successfully.</p>
                
                <h3>Submitted Data:</h3>
                <div class=\"form-data\">
                    <p><strong>Name:</strong> " . $name . "</p>
                    <p><strong>Email:</strong> " . $email . "</p>
                    <p><strong>Message:</strong> " . nl2br($message) . "</p>
                    <p><strong>Submitted at:</strong> " . date("Y-m-d H:i:s") . "</p>
                </div>
                
                <p><a href=\"javascript:history.back()\">Go back to form</a></p>
            </div>
        </body>
        </html>";
    } else {
        // Display errors if validation failed
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submission Error</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .error { color: red; }
            </style>
        </head>
        <body>
            <div class=\"container\">
                <h2>Form Submission Error</h2>
                <p class=\"error\">There were errors in your form submission:</p>
                
                <ul>";
        if (!empty($nameErr)) {
            echo "<li>Name: " . $nameErr . "</li>";
        }
        if (!empty($emailErr)) {
            echo "<li>Email: " . $emailErr . "</li>";
        }
        echo "      </ul>
                
                <p><a href=\"javascript:history.back()\">Go back to fix errors</a></p>
            </div>
        </body>
        </html>";
    }
} else {
    // If the form wasn't submitted via POST, show the form
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 20px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input[type=\"text\"], input[type=\"email\"], textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            textarea { height: 120px; resize: vertical; }
            input[type=\"submit\"] { background-color: #007cba; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
            input[type=\"submit\"]:hover { background-color: #005a87; }
        </style>
    </head>
    <body>
        <div class=\"container\">
            <h2>Contact Form</h2>
            <form method=\"post\" action=\"" . htmlspecialchars($_SERVER["PHP_SELF"]) . "\">
                <div class=\"form-group\">
                    <label for=\"name\">Name *</label>
                    <input type=\"text\" id=\"name\" name=\"name\" required>
                </div>
                
                <div class=\"form-group\">
                    <label for=\"email\">Email *</label>
                    <input type=\"email\" id=\"email\" name=\"email\" required>
                </div>
                
                <div class=\"form-group\">
                    <label for=\"message\">Message</label>
                    <textarea id=\"message\" name=\"message\"></textarea>
                </div>
                
                <input type=\"submit\" value=\"Submit\">
            </form>
        </div>
    </body>
    </html>";
}
?>