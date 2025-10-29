import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http库（需要在pubspec.yaml中添加http依赖）
    // 这里我们模拟网络请求，实际使用时请替换为真实的HTTP请求
    print('Fetching data from: $url');
    
    // 使用真实的网络请求获取数据
    String data = await _fetchNetworkData(url);
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 保存数据到文件
    File file = File(randomFileName);
    await file.writeAsString(data);
    
    print('Data saved to: $file');
    return randomFileName;
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 使用HTTP包进行真实的网络请求
Future<String> _fetchNetworkData(String url) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 添加时间戳信息到响应数据
      Map<String, dynamic> responseData = jsonDecode(response.body);
      Map<String, dynamic> result = {
        'url': url,
        'timestamp': DateTime.now().toIso8601String(),
        'data': responseData
      };
      
      return jsonEncode(result);
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Network request failed: $e');
    // 如果网络请求失败，返回模拟数据
    return _simulateNetworkData(url);
  }
}

/// 模拟网络请求（当真实请求失败时的备选方案）
Future<String> _simulateNetworkData(String url) async {
  // 模拟网络延迟
  await Future.delayed(Duration(seconds: 1));
  
  // 返回模拟的网络数据
  Map<String, dynamic> mockData = {
    'url': url,
    'timestamp': DateTime.now().toIso8601String(),
    'data': {
      'title': 'Sample Data',
      'description': 'This is simulated network data due to network error',
      'items': [
        {'id': 1, 'name': 'Item 1'},
        {'id': 2, 'name': 'Item 2'},
        {'id': 3, 'name': 'Item 3'},
      ]
    }
  };
  
  return jsonEncode(mockData);
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 使用http包的真实网络请求示例（需要添加http依赖）
/// 
/// 要使用真实的HTTP请求，请在pubspec.yaml中添加：
/// dependencies:
///   http: ^0.13.5
/// 
/// 然后导入并使用：
/// 
/// import 'package:http/http.dart' as http;
/// 
/// Future<String> fetchRealNetworkData(String url) async {
///   final response = await http.get(Uri.parse(url));
///   
///   if (response.statusCode == 200) {
///     return response.body;
///   } else {
///     throw Exception('Failed to load data: ${response.statusCode}');
///   }
/// }

void main() async {
  print('Starting network data fetcher...');
  
  try {
    // 示例URL
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    
    // 获取网络数据并保存到随机命名的.dart文件
    String fileName = await fetchAndSaveNetworkData(url);
    
    print('Successfully saved network data to: $fileName');
  } catch (e) {
    print('Failed to fetch and save network data: $e');
  }
}