Future<int> fetchUserId() async {
  await Future.delayed(Duration(seconds: 1));
  return 123;
}

Future<String> fetchUserDetails(int userId) async {
  await Future.delayed(Duration(seconds: 1));
  return 'User #$userId: Capital Guy';
}

void main() async {
  print('Fetching user ID...');
  int id = await fetchUserId();

  print('Fetching user details for ID $id...');
  String name = await fetchUserDetails(id);

  print('User name: $name');
}
