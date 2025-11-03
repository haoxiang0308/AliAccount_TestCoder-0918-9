// Thrift service definition example
namespace java com.example.thrift
namespace py example.thrift
namespace cpp example.thrift

// Define a simple data structure
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

// Exception definition
exception UserNotFoundException {
  1: string message
}

// Define the service with RPC methods
service UserService {
  // Create a new user
  User createUser(1: User user),
  
  // Get user by ID
  User getUser(1: i32 userId) throws (1: UserNotFoundException e),
  
  // Update user information
  User updateUser(1: User user) throws (1: UserNotFoundException e),
  
  // Delete user by ID
  bool deleteUser(1: i32 userId) throws (1: UserNotFoundException e),
  
  // Get all users
  list<User> getAllUsers(),
  
  // Check if service is alive
  bool ping(),
  
  // Get server status
  string getStatus()
}