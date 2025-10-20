<?php
/**
 * Form Processing Script
 * Handles form submission and processes form data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name'], ENT_QUOTES, 'UTF-8') : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email'], ENT_QUOTES, 'UTF-8') : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message'], ENT_QUOTES, 'UTF-8') : '';
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }
    
    if (empty($message)) {
        $errors[] = 'Message is required';
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Here you would typically save to database, send email, etc.
        $timestamp = date('Y-m-d H:i:s');
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => $timestamp
        ];
        
        // Save to a file (for demonstration)
        $logData = "Name: $name, Email: $email, Message: $message, Time: $timestamp\n";
        file_put_contents('form_submissions.txt', $logData, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Submission Success</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <h1>Form Submitted Successfully!</h1>
            <p class='success'>Thank you, <strong>$name</strong>, for your message.</p>
            <p>We'll contact you at <strong>$email</strong> soon.</p>
            <p><a href=''>Submit another form</a></p>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .error { color: red; }
            </style>
        </head>
        <body>
            <h1>Form Errors</h1>
            <ul class='error'>";
        foreach ($errors as $error) {
            echo "<li>$error</li>";
        }
        echo "</ul>
            <p><a href=''>Go back to form</a></p>
        </body>
        </html>";
    }
} else {
    // Display the form if not a POST request
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; }
            form { max-width: 500px; }
            label { display: block; margin-top: 15px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; margin-top: 5px; }
            input[type='submit'] { background: #007cba; color: white; border: none; padding: 10px 20px; cursor: pointer; margin-top: 20px; }
            input[type='submit']:hover { background: #005a87; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method='POST' action=''>
            <label for='name'>Name:</label>
            <input type='text' id='name' name='name' required>
            
            <label for='email'>Email:</label>
            <input type='email' id='email' name='email' required>
            
            <label for='message'>Message:</label>
            <textarea id='message' name='message' rows='5' required></textarea>
            
            <input type='submit' value='Submit'>
        </form>
    </body>
    </html>";
}
?>