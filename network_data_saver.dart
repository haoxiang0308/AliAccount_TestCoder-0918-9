import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// 
/// [url] - 要获取数据的网络地址
/// [directory] - 保存文件的目录路径，默认为当前目录
/// 返回生成的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName.dart';
      
      // 将数据写入文件
      await File(filePath).writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  StringBuffer stringBuffer = StringBuffer();
  for (int i = 0; i < 10; i++) {
    stringBuffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return 'data_${stringBuffer.toString()}';
}

/// 示例用法
void main() async {
  // 示例：获取JSONPlaceholder的用户数据
  try {
    String filePath = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/users',
      directory: '.',
    );
    print('文件创建完成: $filePath');
  } catch (e) {
    print('执行失败: $e');
  }
}