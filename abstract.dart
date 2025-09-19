import 'dart:convert';

abstract class DataFormatter {
  String format(Map<String, dynamic> data);
}

class JSONFormatter extends DataFormatter {
  @override
  String format(Map<String, dynamic> data) {
    return jsonEncode(data);
  }
}

class KeyValueFormatter extends DataFormatter {
  @override
  String format(Map<String, dynamic> data) {
    return data.entries
        .map((entry) => '${entry.key}: ${entry.value}')
        .join('\n');
  }
}

void main() {
  Map<String, dynamic> sampleData = {
    'name': 'Capital Guy',
    'age': 19,
    'city': 'Jizzakh'
  };

  List<DataFormatter> formatters = [
    JSONFormatter(),
    KeyValueFormatter(),
  ];

  for (var formatter in formatters) {
    print('--- ${formatter.runtimeType} ---');
    print(formatter.format(sampleData));
    print('');
  }
}
