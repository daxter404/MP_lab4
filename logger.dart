mixin Logger {
  void log(String message) {
    print('[LOG] $message');
  }
}

class DataService with Logger {
  void fetchData() {
    log('Fetching data...');
    log('Data fetched successfully.');
  }
}

void main() {
  var service = DataService();
  service.fetchData();
}
