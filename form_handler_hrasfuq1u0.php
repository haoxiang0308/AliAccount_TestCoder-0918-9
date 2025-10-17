<?php
// PHP script to handle form processing
// This script processes form data, validates it, sanitizes it, and saves it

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

// Function to save form data to a file
function saveFormData($data) {
    $filename = 'form_data_' . date('Y-m-d_H-i-s') . '.txt';
    $content = "Form Submission Data:\n";
    $content .= "Timestamp: " . date('Y-m-d H:i:s') . "\n";
    foreach ($data as $key => $value) {
        $content .= ucfirst($key) . ": " . $value . "\n";
    }
    $content .= "--------------------------\n\n";
    
    file_put_contents($filename, $content, FILE_APPEND | LOCK_EX);
    return $filename;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = array();
    $formData = array();
    
    // Process name
    if (empty($_POST["name"])) {
        $errors[] = "Name is required";
        $name = "";
    } else {
        $name = sanitizeInput($_POST["name"]);
        if (!preg_match("/^[a-zA-Z-' ]*$/",$name)) {
            $errors[] = "Only letters and white space allowed in name";
        }
        $formData['name'] = $name;
    }
    
    // Process email
    if (empty($_POST["email"])) {
        $errors[] = "Email is required";
        $email = "";
    } else {
        $email = sanitizeInput($_POST["email"]);
        if (!validateEmail($email)) {
            $errors[] = "Invalid email format";
        }
        $formData['email'] = $email;
    }
    
    // Process message
    if (empty($_POST["message"])) {
        $errors[] = "Message is required";
        $message = "";
    } else {
        $message = sanitizeInput($_POST["message"]);
        $formData['message'] = $message;
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        $savedFile = saveFormData($formData);
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to file: $savedFile</p>";
        echo "<p>Name: " . $formData['name'] . "</p>";
        echo "<p>Email: " . $formData['email'] . "</p>";
        echo "<p>Message: " . $formData['message'] . "</p>";
    } else {
        echo "<h2>Errors occurred:</h2><ul>";
        foreach ($errors as $error) {
            echo "<li>$error</li>";
        }
        echo "</ul>";
        echo '<a href="#" onclick="window.history.back();">Go back to form</a>';
    }
} else {
    // Display a sample form if accessed directly
    echo '
    <h2>Sample Form</h2>
    <form method="post" action="' . htmlspecialchars($_SERVER["PHP_SELF"]) . '">
        Name: <input type="text" name="name" required><br><br>
        E-mail: <input type="email" name="email" required><br><br>
        Message: <textarea name="message" required></textarea><br><br>
        <input type="submit" name="submit" value="Submit">
    </form>';
}
?>