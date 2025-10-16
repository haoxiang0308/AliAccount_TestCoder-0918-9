import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 生成随机.dart文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return 'network_data_${randomString}.dart';
}




/// 实际的网络请求函数
Future<String> fetchNetworkDataAndSaveReal(String url) async {
  try {
    final response = await http.get(
      Uri.parse(url),
      headers: {'User-Agent': 'Dart Network Data Fetcher 1.0'}
    );
    
    if (response.statusCode == 200) {
      // 成功获取数据
      String content = '''// Auto-generated file containing network data
// Generated at: ${DateTime.now().toIso8601String()}
// Source: $url
// Status Code: ${response.statusCode}

const String networkData = r"""${response.body}""";

// Example usage:
// print('Data: \$networkData');
''';
      
      String randomFileName = _generateRandomFileName();
      File file = File(randomFileName);
      await file.writeAsString(content);
      
      return randomFileName;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error: $e');
    rethrow;
  }
}

void main() async {
  // 示例使用
  String url = 'https://httpbin.org/get?test=data';
  String fileName = await fetchNetworkDataAndSaveReal(url);
  print('File created: $fileName');
}