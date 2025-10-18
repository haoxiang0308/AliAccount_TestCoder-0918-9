<?php
// Simple form handler script
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize input data
    $name = htmlspecialchars($_POST['name'] ?? '');
    $email = htmlspecialchars($_POST['email'] ?? '');
    $message = htmlspecialchars($_POST['message'] ?? '');
    
    // Validation
    $errors = [];
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    if (empty($email) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Valid email is required';
    }
    if (empty($message)) {
        $errors[] = 'Message is required';
    }
    
    if (empty($errors)) {
        // Save data to a file (in a real app, you'd likely use a database)
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        $filename = 'form_submissions_' . date('Y-m-d') . '.json';
        $jsonData = json_encode($data, JSON_PRETTY_PRINT);
        
        file_put_contents($filename, $jsonData . "\n", FILE_APPEND | LOCK_EX);
        
        echo "Form submitted successfully!";
    } else {
        echo "Errors occurred:\n";
        foreach ($errors as $error) {
            echo "- " . $error . "\n";
        }
    }
} else {
    // Display a simple form for testing
    echo '
    <form method="post">
        <p>
            <label>Name: <input type="text" name="name" required></label>
        </p>
        <p>
            <label>Email: <input type="email" name="email" required></label>
        </p>
        <p>
            <label>Message: <textarea name="message" required></textarea></label>
        </p>
        <p>
            <input type="submit" value="Submit">
        </p>
    </form>';
}
?>