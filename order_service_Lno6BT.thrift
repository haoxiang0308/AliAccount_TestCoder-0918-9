// Определение Thrift-сервиса для обработки заказов

namespace java com.example.orderservice
namespace py order_service

// Структура для представления товара
struct Item {
    1: required i32 id,
    2: required string name,
    3: required double price,
    4: required i32 quantity
}

// Структура для представления адреса
struct Address {
    1: required string street,
    2: required string city,
    3: required string state,
    4: required string zipCode,
    5: required string country
}

// Структура для представления заказа
struct Order {
    1: required i64 orderId,
    2: required list<Item> items,
    3: required Address shippingAddress,
    4: required string customerEmail,
    5: required double totalAmount,
    6: optional string status = "PENDING",
    7: optional i64 createdAt
}

// Исключение для ошибок сервиса
exception OrderException {
    1: string message
}

// Основной сервис для обработки заказов
service OrderService {
    // Создать новый заказ
    i64 createOrder(1: Order order) throws (1: OrderException ex),
    
    // Получить информацию о заказе по ID
    Order getOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Обновить статус заказа
    void updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
    
    // Получить все заказы клиента
    list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
    
    // Отменить заказ
    void cancelOrder(1: i64 orderId) throws (1: OrderException ex)
}