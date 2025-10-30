import redis
import random
import string

def generate_random_filename():
    """Generate a random string to use as part of the filename"""
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def set_redis_key_value():
    """Connect to Redis and set a key-value pair"""
    try:
        # Connect to Redis (default host is localhost, port 6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key and value for demonstration
        random_key = f"key_{generate_random_filename()}"
        random_value = f"value_{generate_random_filename()}"
        
        # Set the key-value pair in Redis
        result = r.set(random_key, random_value)
        
        print(f"Successfully set key '{random_key}' with value '{random_value}'")
        print(f"Set operation result: {result}")
        
        # Verify by getting the value back
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
    except redis.ConnectionError:
        print("Could not connect to Redis server. Please make sure Redis is running.")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    set_redis_key_value()