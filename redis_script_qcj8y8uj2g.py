import redis

# Connect to Redis (default host is localhost, port 6379)
r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)

# Set a key-value pair in Redis
key = "example_key"
value = "example_value"
result = r.set(key, value)

print(f"Key '{key}' set with value '{value}': {result}")

# Verify by retrieving the value
retrieved_value = r.get(key)
print(f"Retrieved value for key '{key}': {retrieved_value}")