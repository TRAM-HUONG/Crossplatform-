Future<String> layTen() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'Nguyễn Minh Anh';
}

Future<int> laySoThongBao() async {
  await Future.delayed(const Duration(seconds: 2));
  return 5;
}

Future<void> main() async {
  final sw = Stopwatch()..start();

  // Chạy đồng thời cả 2 tác vụ độc lập
  final results = await Future.wait<dynamic>([layTen(), laySoThongBao()]);

  sw.stop();
  print('Tên: ${results[0]} | Thông báo: ${results[1]}');
  print('Tổng thời gian: ${sw.elapsedMilliseconds}ms');
}
