import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    final responseBody = response.body;
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 创建文件并写入数据
    final file = File(randomFileName);
    await file.writeAsString(
      '// 网络数据保存文件\n'
      '// 获取自: $url\n'
      '// 时间: ${DateTime.now()}\n\n'
      'const networkData = r\'\'\'\n'
      '${responseBody}\n'
      '\'\'\';\n',
    );
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

// 使用示例
void main() async {
  try {
    // 示例使用，获取一个JSONPlaceholder API的数据
    final fileName = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('文件保存成功: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}