import pytest

def reverse_string(s):
    """Helper function to reverse a string."""
    return s[::-1]

def test_string_reversal():
    """Test function to verify string reversal works correctly."""
    # Test with a simple string
    assert reverse_string("hello") == "olleh"
    
    # Test with an empty string
    assert reverse_string("") == ""
    
    # Test with a single character
    assert reverse_string("a") == "a"
    
    # Test with a palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test with numbers and letters
    assert reverse_string("abc123") == "321cba"
    
    # Test with special characters
    assert reverse_string("!@#$%") == "%$#@!"
    
    # Test with spaces
    assert reverse_string("hello world") == "dlrow olleh"

if __name__ == "__main__":
    pytest.main()