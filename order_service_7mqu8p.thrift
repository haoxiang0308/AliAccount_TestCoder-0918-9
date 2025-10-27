namespace java com.example.orderservice
namespace cpp order_service
namespace py order_service

// Типы данных для заказа
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: i32 quantity,
  4: double price
}

struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt
}

struct CreateOrderRequest {
  1: i64 userId,
  2: list<OrderItem> items
}

struct CreateOrderResponse {
  1: bool success,
  2: i64 orderId,
  3: string message
}

struct GetOrderRequest {
  1: i64 orderId
}

struct GetOrderResponse {
  1: bool success,
  2: Order order,
  3: string message
}

exception OrderException {
  1: string message
}

// Определение сервиса
service OrderService {
  // Создать новый заказ
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Получить информацию о заказе
  GetOrderResponse getOrder(1: GetOrderRequest request) throws (1: OrderException ex),
  
  // Обновить статус заказа
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Получить список заказов пользователя
  list<Order> getUserOrders(1: i64 userId) throws (1: OrderException ex)
}