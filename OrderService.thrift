namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an Order struct
struct Order {
    1: i64 id,
    2: string customerName,
    3: string customerEmail,
    4: list<OrderItem> items,
    5: double totalAmount,
    6: string status,
    7: i64 createdAt
}

// Define an OrderItem struct
struct OrderItem {
    1: i64 productId,
    2: string productName,
    3: i32 quantity,
    4: double unitPrice
}

// Define exceptions
exception OrderNotFoundException {
    1: string message
}

exception InvalidOrderException {
    1: string message
}

// Define the OrderService
service OrderService {
    // Create a new order
    Order createOrder(1: Order order) throws (1: InvalidOrderException e),
    
    // Get an order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Update an existing order
    Order updateOrder(1: Order order) throws (1: OrderNotFoundException e, 2: InvalidOrderException e),
    
    // Delete an order by ID
    void deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: string customerEmail),
    
    // Change order status
    Order updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e),
    
    // Get all orders
    list<Order> getAllOrders()
}