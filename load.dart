Future<void> fetchConfiguration() async {
  await Future.delayed(Duration(seconds: 1));
  print('Configuration fetched.');
}

Future<void> loadResources() async {
  await Future.delayed(Duration(seconds: 2));
  print('Resources loaded.');
}

void main() async {
  print('Starting system...');

  await Future.wait([
    fetchConfiguration(),
    loadResources(),
  ]);

  print('System Ready');
}
