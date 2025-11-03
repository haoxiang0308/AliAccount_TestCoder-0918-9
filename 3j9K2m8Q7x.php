<?php
/**
 * Validates an email address.
 * 
 * @param string $email The email address to validate
 * @return bool True if the email is valid, false otherwise
 */
function validateEmail($email) {
    // Check if the email is syntactically correct
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Example usage:
// $email = "example@example.com";
// if (validateEmail($email)) {
//     echo "The email is valid.";
// } else {
//     echo "The email is invalid.";
// }
?>