import random
import string
import json
from datetime import datetime
import os

def generate_random_filename(extension='txt'):
    """Generate a random filename with the specified extension"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.{extension}"

def process_form_data(form_data):
    """Process form data and save to a file with random name"""
    # Sanitize form data (similar to htmlspecialchars in PHP)
    sanitized_data = {}
    for key, value in form_data.items():
        if isinstance(value, str):
            # Basic sanitization - replace potentially dangerous characters
            sanitized_value = value.replace('<', '&lt;').replace('>', '&gt;')
            sanitized_data[key] = sanitized_value
        else:
            sanitized_data[key] = value

    # Create a result object
    result = {
        'status': 'success',
        'message': 'Form submitted successfully!',
        'data': sanitized_data
    }

    # Save form data to a log file
    timestamp = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    log_entry = f"{timestamp} - {json.dumps(sanitized_data)}\n"
    
    with open('form_submissions.txt', 'a', encoding='utf-8') as log_file:
        log_file.write(log_entry)

    # Generate a random filename and save the processed data
    random_filename = generate_random_filename('json')
    
    with open(random_filename, 'w', encoding='utf-8') as output_file:
        json.dump(result, output_file, indent=2)

    return result, random_filename

def create_sample_form():
    """Create a simple HTML form for testing purposes"""
    form_html = """
<!DOCTYPE html>
<html>
<head>
    <title>Form Processing Example</title>
</head>
<body>
    <h2>Sample Form</h2>
    <form method="POST" action="process_form.py">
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
            <textarea id="message" name="message"></textarea>
        </p>
        <p>
            <input type="submit" value="Submit">
        </p>
    </form>
</body>
</html>
"""
    return form_html

# Example usage
if __name__ == "__main__":
    # Simulate form data (in a real scenario, this would come from a web request)
    sample_form_data = {
        'name': 'John Doe',
        'email': 'john@example.com',
        'message': 'This is a test message.'
    }

    # Process the form data
    result, random_filename = process_form_data(sample_form_data)

    print("Form Processing Result")
    print(f"Status: {result['status']}")
    print(f"Message: {result['message']}")
    print(f"Data saved with random filename: {random_filename}")
    print("\nSubmitted Data:")
    for key, value in result['data'].items():
        print(f"  {key}: {value}")

    print(f"\nThe script has created the file: {random_filename}")
    print(f"Form submissions are logged in: form_submissions.txt")