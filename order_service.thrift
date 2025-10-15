namespace java com.example.orderservice
namespace py order_service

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
  2: list<OrderItem> items,
  3: string customerEmail,
  4: string status,
  5: double totalAmount,
  6: i64 createdAt
}

// Exception for order-related errors
exception OrderException {
  1: string message
}

// Service definition for order processing
service OrderService {
  // Create a new order
  i64 createOrder(1: list<OrderItem> items, 2: string customerEmail) throws (1: OrderException ex),
  
  // Get order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Update order status
  void updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // List all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
  
  // Cancel an order
  void cancelOrder(1: i64 orderId) throws (1: OrderException ex)
}