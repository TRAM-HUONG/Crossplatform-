Future<String> layLoiChao() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'Chào bạn đến với Flutter!';
}

Future<void> main() async {
  print('Đang tải...');
  final loiChao = await layLoiChao(); // Chờ 2 giây ở đây rồi mới in
  print(loiChao);
}
