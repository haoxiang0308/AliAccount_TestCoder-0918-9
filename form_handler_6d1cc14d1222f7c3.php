<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and processes data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define form fields and their validation rules
$form_fields = [
    'name' => ['required' => true, 'type' => 'string', 'min_length' => 2, 'max_length' => 50],
    'email' => ['required' => true, 'type' => 'email'],
    'message' => ['required' => true, 'type' => 'string', 'min_length' => 10, 'max_length' => 500],
    'age' => ['required' => false, 'type' => 'integer', 'min' => 1, 'max' => 120]
];

// Function to validate form data
function validateField($value, $rules) {
    // Check if required and empty
    if ($rules['required'] && empty(trim($value))) {
        return "Field is required";
    }
    
    if (!empty(trim($value))) {
        // Type validation
        switch ($rules['type']) {
            case 'email':
                if (!filter_var($value, FILTER_VALIDATE_EMAIL)) {
                    return "Invalid email format";
                }
                break;
            case 'integer':
                if (!filter_var($value, FILTER_VALIDATE_INT, 
                    ["options" => ["min_range" => $rules['min'] ?? 0, "max_range" => $rules['max'] ?? PHP_INT_MAX]])) {
                    return "Value must be an integer between " . ($rules['min'] ?? 0) . " and " . ($rules['max'] ?? PHP_INT_MAX);
                }
                break;
            case 'string':
                $str_len = strlen($value);
                if (isset($rules['min_length']) && $str_len < $rules['min_length']) {
                    return "Value is too short (minimum {$rules['min_length']} characters)";
                }
                if (isset($rules['max_length']) && $str_len > $rules['max_length']) {
                    return "Value is too long (maximum {$rules['max_length']} characters)";
                }
                break;
        }
    }
    
    return null; // No error
}

// Function to sanitize input
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = [];
    $sanitized_data = [];
    
    // Validate each field
    foreach ($form_fields as $field_name => $rules) {
        $value = $_POST[$field_name] ?? '';
        $error = validateField($value, $rules);
        
        if ($error) {
            $errors[$field_name] = $error;
        } else {
            $sanitized_data[$field_name] = sanitizeInput($value);
        }
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Save to file (in a real application, you'd likely save to a database)
        $log_entry = date('Y-m-d H:i:s') . " - Form submission:\n";
        foreach ($sanitized_data as $key => $value) {
            $log_entry .= "$key: " . ($key === 'password' ? '[HIDDEN]' : $value) . "\n";
        }
        $log_entry .= "---\n";
        
        file_put_contents('form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
<html>
<head>
    <title>Form Submission Result</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .success { color: green; padding: 15px; background-color: #dff0d8; border: 1px solid #d6e9c6; border-radius: 4px; }
        .data { margin-top: 20px; }
        .data p { margin: 5px 0; }
    </style>
</head>
<body>
    <div class='container'>
        <h2>Form Submitted Successfully!</h2>
        <p class='success'>Thank you for your submission. Your form has been processed successfully.</p>
        <div class='data'>
            <h3>Submitted Data:</h3>";
        
        foreach ($sanitized_data as $key => $value) {
            echo "<p><strong>" . ucfirst($key) . ":</strong> " . $value . "</p>";
        }
        
        echo "      </div>
    </div>
</body>
</html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
<html>
<head>
    <title>Form Errors</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .error { color: red; padding: 15px; background-color: #f2dede; border: 1px solid #ebccd1; border-radius: 4px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class='container'>
        <h2>Form Errors</h2>
        <p>Please correct the following errors:</p>";
        
        foreach ($errors as $field => $error) {
            echo "<div class='error'><strong>" . ucfirst($field) . ":</strong> " . $error . "</div>";
        }
        
        echo "      <p><a href='javascript:history.back()'>Go back to form</a></p>
    </div>
</body>
</html>";
    }
} else {
    // Display the form if accessed directly
    echo "<!DOCTYPE html>
<html>
<head>
    <title>Contact Form</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type='text'], input[type='email'], input[type='number'], textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        textarea { height: 120px; resize: vertical; }
        input[type='submit'] { background-color: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
        input[type='submit']:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <div class='container'>
        <h2>Contact Form</h2>
        <form method='post' action=''>
            <div class='form-group'>
                <label for='name'>Name *</label>
                <input type='text' id='name' name='name' required>
            </div>
            
            <div class='form-group'>
                <label for='email'>Email *</label>
                <input type='email' id='email' name='email' required>
            </div>
            
            <div class='form-group'>
                <label for='age'>Age</label>
                <input type='number' id='age' name='age' min='1' max='120'>
            </div>
            
            <div class='form-group'>
                <label for='message'>Message *</label>
                <textarea id='message' name='message' required></textarea>
            </div>
            
            <input type='submit' value='Submit'>
        </form>
    </div>
</body>
</html>";
}
?>