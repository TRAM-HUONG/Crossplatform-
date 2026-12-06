Future<String> dangNhap(String ten) async {
  await Future.delayed(const Duration(seconds: 1));
  return 'TOKEN_$ten';
}

Future<String> layHoSo(String token) async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Hồ sơ của $token: Hương';
}

Future<void> main() async {
  final token = await dangNhap('huong');
  final hoSo = await layHoSo(token);
  print(hoSo);
}
