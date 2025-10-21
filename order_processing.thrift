namespace java com.example.order
namespace py order_service
namespace go order

// Define an order item
struct OrderItem {
  1: i32 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

// Define an order
struct Order {
  1: i64 order_id,
  2: string customer_id,
  3: list<OrderItem> items,
  4: double total_amount,
  5: string status,
  6: i64 created_at
}

// Define possible responses
struct OrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

struct OrdersResponse {
  1: bool success,
  2: string message,
  3: list<Order> orders
}

exception OrderException {
  1: string message
}

// Define the service
service OrderService {
  // Create a new order
  OrderResponse create_order(1: Order order) throws (1: OrderException ex),
  
  // Get an order by ID
  OrderResponse get_order(1: i64 order_id) throws (1: OrderException ex),
  
  // Update order status
  OrderResponse update_order_status(1: i64 order_id, 2: string status) throws (1: OrderException ex),
  
  // Get all orders for a customer
  OrdersResponse get_orders_by_customer(1: string customer_id) throws (1: OrderException ex),
  
  // Cancel an order
  OrderResponse cancel_order(1: i64 order_id) throws (1: OrderException ex)
}