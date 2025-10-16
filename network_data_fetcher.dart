import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发送HTTP请求获取数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 成功获取数据
      final data = response.body;
      
      // 解析JSON数据（如果响应是JSON格式）
      dynamic jsonData;
      try {
        jsonData = jsonDecode(data);
      } catch (e) {
        // 如果不是JSON格式，保持原始数据
        jsonData = {'raw_data': data};
        print('响应不是有效的JSON格式，保存为原始数据');
      }
      
      // 生成随机文件名
      final random = Random();
      String randomFileName = 'network_data_${random.nextInt(1000000)}.dart';
      
      // 创建文件内容
      String fileContent = '''
// 文件生成时间: ${DateTime.now()}
// 数据来源: $url
// 响应状态码: ${response.statusCode}

/// 从网络获取的数据
class NetworkData {
  /// 响应状态码
  static const int statusCode = ${response.statusCode};
  
  /// 数据来源URL
  static const String sourceUrl = '$url';
  
  /// 数据获取时间
  static const String timestamp = '${DateTime.now().toIso8601String()}';
  
  /// 响应头信息
  static Map<String, String> get headers => ${_formatMapForCode(response.headers)};
  
  /// 原始响应数据
  static const String rawData = r"""$data""";
  
  /// 解析后的数据 (如果响应是JSON格式)
  static const String jsonData = r"""${jsonEncode(jsonData)}""";
}
''';
      
      // 写入文件
      final file = File(randomFileName);
      await file.writeAsString(fileContent);
      
      print('数据已保存到文件: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 辅助函数：格式化Map以便在代码中使用
String _formatMapForCode(Map<String, String> map) {
  if (map.isEmpty) return '{}';
  String result = '{\n';
  map.forEach((key, value) {
    result += "    '$key': '$value',\n";
  });
  result += '  }';
  return result;
}

/// 使用示例
void main() async {
  try {
    // 使用示例URL
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String fileName = await fetchAndSaveNetworkData(url);
    print('完成！数据已保存到: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}