def reverse_string(s):
    """Function to reverse a string."""
    return s[::-1]


def test_reverse_string():
    """Pytest function to test string reversal."""
    # Test case 1: Normal string
    assert reverse_string("hello") == "olleh"
    
    # Test case 2: Empty string
    assert reverse_string("") == ""
    
    # Test case 3: Single character
    assert reverse_string("a") == "a"
    
    # Test case 4: Palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test case 5: String with spaces
    assert reverse_string("hello world") == "dlrow olleh"
    
    # Test case 6: String with numbers and letters
    assert reverse_string("abc123") == "321cba"
    
    print("All tests passed!")


if __name__ == "__main__":
    test_reverse_string()