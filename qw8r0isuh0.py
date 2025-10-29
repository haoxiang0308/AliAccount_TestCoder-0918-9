import redis
import random
import string

def set_redis_key_value():
    """Sets a key-value pair in Redis"""
    try:
        # Connect to Redis (assumes Redis is running on localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key and value for demonstration
        random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8))
        random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=12))
        
        # Set the key-value in Redis
        result = r.set(random_key, random_value)
        
        if result:
            print(f"Successfully set key '{random_key}' with value '{random_value}' in Redis")
            
            # Let's also retrieve and print the value to confirm
            retrieved_value = r.get(random_key)
            print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        else:
            print("Failed to set key-value in Redis")
            
    except redis.ConnectionError:
        print("Could not connect to Redis server. Please make sure Redis is running.")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    set_redis_key_value()