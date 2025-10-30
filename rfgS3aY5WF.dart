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
