namespace java com.example.orderservice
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
  3: string message
}

// Request for getting an order
struct GetOrderRequest {
  1: i64 orderId
}

// Response for getting an order
struct GetOrderResponse {
  1: bool success,
  2: Order order,
  3: string message
}

// Exception for order not found
exception OrderNotFoundException {
  1: string message
}

// Exception for invalid input
exception InvalidInputException {
  1: string message
}

// The main service definition
service OrderService {
  // Create a new order
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: InvalidInputException invalidInput),
  
  // Get an existing order by ID
  GetOrderResponse getOrder(1: GetOrderRequest request) throws (1: OrderNotFoundException notFound),
  
  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException notFound),
  
  // List all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail)
}