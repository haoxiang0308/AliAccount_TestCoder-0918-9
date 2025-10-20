namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Define an order item
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Define an order
struct Order {
  1: i64 orderId,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

// Request for creating an order
struct CreateOrderRequest {
  1: string customerName,
  2: string customerEmail,
  3: list<OrderItem> items
}

// Response for creating an order
struct CreateOrderResponse {
  1: bool success,
  2: i64 orderId,
  3: double totalAmount,
  4: string message
}

// Request for getting an order
struct GetOrderRequest {
  1: i64 orderId
}

// Exception for order not found
exception OrderNotFoundException {
  1: string message
}

// Exception for invalid order data
exception InvalidOrderException {
  1: string message
}

// The main service definition
service OrderProcessingService {
  // Create a new order
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: InvalidOrderException e),
  
  // Get an existing order by ID
  Order getOrder(1: GetOrderRequest request) throws (1: OrderNotFoundException e),
  
  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e),
  
  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e)
}