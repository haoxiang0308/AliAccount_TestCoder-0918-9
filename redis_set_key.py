import redis
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create the Python script content that sets a key-value in Redis
script_content = '''import redis

# Connect to Redis (assuming default localhost:6379)
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    
    # Set a key-value pair in Redis
    key = 'my_key'
    value = 'my_value'
    r.set(key, value)
    
    print(f"Successfully set key '{key}' with value '{value}' in Redis")
    
    # Verify the value was set
    retrieved_value = r.get(key)
    print(f"Retrieved value for key '{key}': {retrieved_value}")
    
except redis.ConnectionError:
    print("Could not connect to Redis server. Please make sure Redis is running.")
except Exception as e:
    print(f"An error occurred: {e}")
'''

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Python script saved to: {random_filename}")