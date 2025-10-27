import configparser
import random
import string

def generate_random_filename(extension=".ini"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def create_database_ini():
    """Create an INI file with database settings."""
    # Create a ConfigParser object
    config = configparser.ConfigParser()
    
    # Add database section with settings
    config['database'] = {
        'host': 'localhost',
        'port': '5432',
        'name': 'myapp_db',
        'username': 'dbuser',
        'password': 'securepassword',
        'ssl_mode': 'require'
    }
    
    # Add connection pool settings
    config['connection_pool'] = {
        'min_connections': '5',
        'max_connections': '20',
        'timeout': '30'
    }
    
    # Add backup settings
    config['backup'] = {
        'enabled': 'true',
        'schedule': '0 2 * * *',  # daily at 2 AM
        'retention_days': '30'
    }
    
    # Generate random filename
    filename = generate_random_filename(".ini")
    
    # Write the configuration to the file
    with open(filename, 'w') as configfile:
        config.write(configfile)
    
    print(f"Database configuration saved to: {filename}")
    return filename

if __name__ == "__main__":
    create_database_ini()