namespace java com.example.chat
namespace py chat_message

struct ChatMessage {
  1: required i64 id,
  2: required string sender,
  3: required string content,
  4: required i64 timestamp,
  5: optional string recipient,
  6: optional bool isRead = false
}

# Ejemplo de servicio que podría usar este mensaje
service ChatService {
  void sendMessage(1: ChatMessage message),
  list<ChatMessage> getMessages(1: string user),
  bool markAsRead(1: i64 messageId)
}