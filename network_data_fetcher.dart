import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    var client = HttpClient();
    
    // 发起HTTP请求
    var request = await client.getUrl(Uri.parse(url));
    var response = await request.close();
    
    // 读取响应数据
    var responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 创建文件并写入数据
    var file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)])
      .join();
  
  return '${randomString}.dart';
}

/// 主函数示例
void main() async {
  // 示例：获取一个简单的JSON数据
  String url = 'https://httpbin.org/json';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('文件保存成功: $fileName');
    
    // 显示文件内容前几行
    File file = File(fileName);
    List<String> lines = await file.readAsLines();
    print('文件内容预览 (前5行):');
    for (int i = 0; i < lines.length && i < 5; i++) {
      print('${i + 1}: ${lines[i]}');
    }
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}

