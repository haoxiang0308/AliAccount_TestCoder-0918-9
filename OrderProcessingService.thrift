namespace java com.example.order
namespace py order_service
namespace php order_service

// Define an Order struct
struct Order {
  1: i64 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt,
  8: i64 updatedAt
}

// Define an OrderItem struct
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Define a request for creating an order
struct CreateOrderRequest {
  1: string customerName,
  2: string customerEmail,
  3: list<OrderItem> items
}

// Define a response for order creation
struct CreateOrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

// Define a request for getting an order
struct GetOrderRequest {
  1: i64 orderId
}

// Define a response for getting an order
struct GetOrderResponse {
  1: bool success,
  2: string message,
  3: optional Order order
}

// Define a request for updating order status
struct UpdateOrderStatusRequest {
  1: i64 orderId,
  2: string newStatus
}

// Define a response for updating order status
struct UpdateOrderStatusResponse {
  1: bool success,
  2: string message
}

// Define the OrderProcessing service
service OrderProcessingService {
  // Create a new order
  CreateOrderResponse createOrder(1: CreateOrderRequest request),
  
  // Get an order by ID
  GetOrderResponse getOrder(1: GetOrderRequest request),
  
  // Update the status of an order
  UpdateOrderStatusResponse updateOrderStatus(1: UpdateOrderStatusRequest request),
  
  // List all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail)
}