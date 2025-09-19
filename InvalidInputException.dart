class InvalidInputException implements Exception {
  final String message;
  InvalidInputException(this.message);

  @override
  String toString() => 'InvalidInputException: $message';
}


void processText(String text) {
  if (text.isEmpty) {
    throw InvalidInputException('Input text cannot be empty.');
  }
  print('Processing text: $text');
}

void main() {
  try {
    String input = ''; 
    processText(input);
  } on InvalidInputException catch (e) {
    print('Error: ${e.message}');
  } catch (e) {
    print('An unexpected error occurred: $e');
  }
}
