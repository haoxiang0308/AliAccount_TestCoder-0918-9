import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave({
  required String url,
  String? directory,
}) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 确定保存目录
    final saveDir = directory ?? Directory.current.path;
    final filePath = '$saveDir/$randomFileName';
    
    // 创建文件并写入数据
    final file = File(filePath);
    await file.writeAsString(
      '// Data fetched from: $url\n'
      '// Fetched at: ${DateTime.now()}\n\n'
      'const networkData = r\'\'\'\n'
      '${response.body}\n'
      '\'\'\';\n',
    );
    
    print('Data successfully saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error fetching or saving data: $e');
    rethrow;
  }
}

void main() async {
  // 示例用法：获取JSONPlaceholder的示例数据
  try {
    final filePath = await fetchNetworkDataAndSave(
      url: 'https://jsonplaceholder.typicode.com/posts/1',
      directory: '/workspace',
    );
    print('File saved at: $filePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}