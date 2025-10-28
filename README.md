# Dart 网络数据获取和保存工具

此项目包含一个Dart异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_fetcher.dart`: 主要的Dart源代码文件，包含异步函数实现
- `pubspec.yaml`: Dart项目的依赖配置文件

## 功能特点

- 异步获取网络数据
- 生成随机命名的.dart文件
- 将获取的数据保存到文件中
- 错误处理机制

## 使用方法

1. 安装Dart SDK
2. 在项目目录中运行 `dart pub get` 安装依赖
3. 运行程序: `dart network_fetcher.dart`

## 代码结构

`fetchAndSaveData` 函数接收一个URL参数，并可选地接收一个目录参数。函数会：
1. 从指定URL获取网络数据
2. 生成一个随机的.dart文件名
3. 将数据保存到该文件中
4. 返回保存文件的路径

## 依赖

此项目依赖于 `http` 包来处理HTTP请求。在实际使用时，请确保在pubspec.yaml中包含了相应的依赖。