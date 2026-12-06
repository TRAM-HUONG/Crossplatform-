Future<String> layDuLieuCoLoi() async {
  await Future.delayed(const Duration(seconds: 1));
  throw Exception('Lỗi mạng: Không thể tải dữ liệu');
}

Future<void> main() async {
  bool isLoading = true;
  print('Đang tải... isLoading = $isLoading');

  try {
    final data = await layDuLieuCoLoi();
    print('Kết quả: $data');
  } catch (e) {
    print('Đã bắt được lỗi: $e');
  } finally {
    isLoading = false;
    print('Hoàn tất. isLoading = $isLoading');
  }
}
