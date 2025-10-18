import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用Dart内置的HttpClient获取网络数据
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode == 200) {
      // 读取响应数据
      var responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    // 随机选择数字或字母
    int choice = random.nextInt(2);
    if (choice == 0) {
      // 添加数字 (0-9)
      randomString += (random.nextInt(10)).toString();
    } else {
      // 添加字母 (A-Z)
      randomString += String.fromCharCode(65 + random.nextInt(26));
    }
  }
  
  return '/workspace/data_$randomString.dart';
}

/// 使用示例
Future<void> main() async {
  // 示例：获取JSONPlaceholder的用户数据
  String url = 'https://jsonplaceholder.typicode.com/users';
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('文件创建完成: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}