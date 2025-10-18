import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// 
/// [url] - 要获取数据的网络地址
/// [directory] - 保存文件的目录路径，默认为当前目录
/// 返回保存的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  HttpClient client = HttpClient();
  try {
    // 发送HTTP请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();

    // 检查响应状态
    if (response.statusCode != 200) {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }

    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$directory/$randomFileName.dart';

    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);

    print('网络数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存网络数据时发生错误: $e');
    rethrow;
  } finally {
    client.close();
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  // 文件名长度为8-16个字符
  int length = random.nextInt(9) + 8;
  
  for (int i = 0; i < length; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }

  return buffer.toString();
}

/// 使用示例和测试函数
void main() async {
  try {
    // 示例1：获取一个公共API的数据并保存
    print('示例1：获取JSONPlaceholder API数据');
    String url1 = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath1 = await fetchAndSaveNetworkData(url1);
    print('文件已保存在: $savedFilePath1\n');

    // 示例2：获取另一个API的数据
    print('示例2：获取另一个API数据');
    String url2 = 'https://httpbin.org/json';
    String savedFilePath2 = await fetchAndSaveNetworkData(url2, directory: '/workspace');
    print('文件已保存在: $savedFilePath2\n');

    print('所有文件已成功保存！');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}