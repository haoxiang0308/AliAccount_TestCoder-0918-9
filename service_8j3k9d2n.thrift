// Thrift service definition with RPC methods
namespace java com.example.service
namespace py example_service
namespace go example_service

// Define a simple data structure
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

struct Message {
  1: i32 id,
  2: string title,
  3: string content,
  4: i64 timestamp
}

// Exception definitions
exception UserNotFound {
  1: string message
}

exception InvalidOperation {
  1: i32 code,
  2: string reason
}

// Service definition with RPC methods
service UserService {
  // Create a new user
  User createUser(1: User user) throws (1: InvalidOperation ouch),
  
  // Get user by ID
  User getUserById(1: i32 userId) throws (1: UserNotFound notFound),
  
  // Update existing user
  bool updateUser(1: User user) throws (1: UserNotFound notFound),
  
  // Delete user by ID
  bool deleteUser(1: i32 userId) throws (1: UserNotFound notFound),
  
  // List all users
  list<User> getAllUsers(),
  
  // Search users by name
  list<User> searchUsersByName(1: string namePattern)
}

service MessageService {
  // Send a message
  i32 sendMessage(1: Message message) throws (1: InvalidOperation ouch),
  
  // Get message by ID
  Message getMessageById(1: i32 messageId) throws (1: InvalidOperation ouch),
  
  // Get messages for a specific user
  list<Message> getMessagesForUser(1: i32 userId) throws (1: UserNotFound notFound),
  
  // Delete a message
  bool deleteMessage(1: i32 messageId) throws (1: InvalidOperation ouch)
}

// A simple utility service
service UtilityService {
  // Ping method for health check
  bool ping(),
  
  // Get server timestamp
  i64 getServerTime(),
  
  // Echo a message back
  string echo(1: string message)
}