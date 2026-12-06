Future<String> layTenSinhVien() {
  return Future.delayed(const Duration(seconds: 2), () => 'Nguyễn Minh Anh');
}

void main() {
  print('1. Bắt đầu yêu cầu dữ liệu...');

  layTenSinhVien().then((ten) {
    print('3. Đã nhận được tên: $ten');
  });

  print('2. Chương trình vẫn chạy tiếp, không bị đứng chờ!');
}
