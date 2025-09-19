Future<String> generateReport() {
  return Future.delayed(
    Duration(seconds: 1),
    () => 'Report generated!',
  );
}

void main() {
  print('Generating report...');
  generateReport().then((result) {
    print(result);
  });
}
