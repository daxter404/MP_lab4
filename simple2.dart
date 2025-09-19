Future<String> generateReport() {
  return Future.delayed(
    Duration(seconds: 1),
    () => 'Report generated!',
  );
}

void main() async {
  print('Generating report...');
  String result = await generateReport();
  print(result);
}
