import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    print('Fetching data from: $url');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName('dart');
      
      // 确定保存目录
      String saveDirectory = directory ?? Directory.current.path;
      String fullPath = '$saveDirectory/$randomFileName';
      
      // 将数据写入文件
      File file = File(fullPath);
      await file.writeAsString(response.body);
      
      print('Data successfully saved to: $fullPath');
      return fullPath;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName(String extension) {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10位随机字符作为文件名
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.$extension';
}

/// 主函数 - 演示用法
void main() async {
  // 示例：获取一个公开API的数据并保存
  try {
    // 这里使用JSONPlaceholder API作为示例
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
  
  // 另一个示例：获取Dart语言的示例代码
  try {
    // 这里使用一个Dart代码示例
    String dartCode = '''
// 示例Dart代码
void main() {
  print('Hello from fetched Dart code!');
  fetchData();
}

Future<void> fetchData() async {
  print('Simulating fetching data...');
  await Future.delayed(Duration(seconds: 1));
  print('Data fetched successfully!');
}
''';
    
    String randomFileName = _generateRandomFileName('dart');
    String fullPath = '${Directory.current.path}/$randomFileName';
    
    File file = File(fullPath);
    await file.writeAsString(dartCode);
    
    print('Dart code example saved to: $fullPath');
  } catch (e) {
    print('Failed to save Dart code example: $e');
  }
}