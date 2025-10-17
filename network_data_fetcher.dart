import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    HttpClient client = HttpClient();
    
    // 发起HTTP请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    // 关闭HTTP客户端
    client.close();
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${DateTime.now().millisecondsSinceEpoch}_$randomString.dart';
}

/// 示例使用
void main() async {
  // 示例：获取JSONPlaceholder API的数据（使用直接JSON URL）
  String url = 'https://httpbin.org/json';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('文件创建完成: $fileName');
    
    // 读取刚刚创建的文件以验证内容
    File file = File(fileName);
    String content = await file.readAsString();
    print('文件内容预览 (前200个字符):');
    print(content.length > 200 ? content.substring(0, 200) + '...' : content);
  } catch (e) {
    print('程序执行失败: $e');
  }
}