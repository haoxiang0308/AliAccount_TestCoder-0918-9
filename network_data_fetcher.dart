import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    // 检查响应状态
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    // 获取响应数据
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 创建文件并写入数据
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成10位随机字符串
  for (int i = 0; i < 10; i++) {
    // 随机选择数字或字母
    int choice = random.nextInt(3);
    if (choice == 0) {
      // 数字
      randomString += String.fromCharCode(random.nextInt(10) + 48);
    } else if (choice == 1) {
      // 大写字母
      randomString += String.fromCharCode(random.nextInt(26) + 65);
    } else {
      // 小写字母
      randomString += String.fromCharCode(random.nextInt(26) + 97);
    }
  }
  
  return '/workspace/${randomString}.dart';
}

/// 示例使用
void main() async {
  // 示例：获取一个公开API的数据（这里使用JSONPlaceholder作为示例）
  // 注意：在实际使用时，请替换为实际的URL
  try {
    // 使用示例URL获取数据
    String fileName = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('成功保存数据到文件: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}