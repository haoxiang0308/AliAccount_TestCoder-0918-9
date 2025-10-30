namespace py message_types
namespace java com.example.message

/**
 * 消息类型枚举定义
 */
enum MessageType {
  TEXT = 1,           // 文本消息
  IMAGE = 2,          // 图片消息
  VIDEO = 3,          // 视频消息
  AUDIO = 4,          // 音频消息
  FILE = 5,           // 文件消息
  SYSTEM = 6,         // 系统消息
  NOTIFICATION = 7,   // 通知消息
  COMMAND = 8         // 命令消息
}