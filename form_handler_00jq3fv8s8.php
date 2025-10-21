<?php
/**
 * Form Processing Script
 * Handles form submission and saves data to a file
 */

// Generate a random filename for the output
$random_filename = 'form_data_' . uniqid() . '.txt';
$output_file = __DIR__ . '/' . $random_filename;

// Check if form was submitted
if ($_POST) {
    // Collect form data
    $form_data = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $form_data[$key] = implode(', ', $value);
        } else {
            $form_data[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Add timestamp
    $form_data['timestamp'] = date('Y-m-d H:i:s');
    
    // Convert to string for saving
    $data_string = "Form Submission Data:\n";
    $data_string .= "-------------------\n";
    foreach ($form_data as $key => $value) {
        $data_string .= "$key: $value\n";
    }
    $data_string .= "\n";
    
    // Save to file
    file_put_contents($output_file, $data_string, FILE_APPEND | LOCK_EX);
    
    // Success message
    echo "<h2>Form submitted successfully!</h2>";
    echo "<p>Data saved to: $random_filename</p>";
    echo "<h3>Submitted Data:</h3><pre>";
    print_r($form_data);
    echo "</pre>";
    
} else {
    // Display a simple form for testing
    echo '<h2>Test Form</h2>';
    echo '<form method="post" action="">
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
                <textarea id="message" name="message" rows="5" cols="40"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
          </form>';
}
?>