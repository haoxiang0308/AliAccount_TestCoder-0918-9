# Dart网络数据获取程序

这个Dart程序包含一个异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能说明

- `fetchAndSaveNetworkData(url)`: 异步获取指定URL的网络数据
- `_generateRandomFileName()`: 生成随机命名的.dart文件名
- 将获取的数据保存到随机命名的.dart文件中

## 代码结构

`network_data_fetcher_simple.dart` 包含以下主要部分：

1. 异步函数 `fetchAndSaveNetworkData(String url)` - 用于获取网络数据
2. 辅助函数 `_generateRandomFileName()` - 生成随机文件名
3. 主函数示例 - 演示如何使用该功能

## 使用方法

1. 确保已安装Dart SDK
2. 运行 `dart pub get` 安装依赖
3. 运行 `dart network_data_fetcher_simple.dart` 执行程序

## 注意事项

- 程序使用Dart内置的HttpClient进行网络请求
- 随机文件名由8位随机数字和字母组成
- 程序会处理网络请求错误并抛出异常