<?php
/**
 * Function to validate an email address
 * @param string $email The email address to validate
 * @return bool True if the email is valid, false otherwise
 */
function validateEmail($email) {
    // Check if the email is properly formatted
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Example usage:
// $isValid = validateEmail("example@example.com");
// echo $isValid ? "Valid email" : "Invalid email";
?>