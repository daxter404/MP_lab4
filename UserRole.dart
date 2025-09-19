enum UserRole {
  admin,
  editor,
  guest
}

class User {
  String name;
  UserRole role;

  // Constructor
  User(this.name, this.role);

  // Method to check edit permission
  bool hasEditPermission() {
    return role == UserRole.admin || role == UserRole.editor;
  }
}

void main() {
  // Create users with different roles
  var user1 = User('Capital Guy', UserRole.admin);
  var user2 = User('php Guy', UserRole.editor);
  var user3 = User('C++ Guy', UserRole.guest);

  // Print whether they have edit permissions
  print('${user1.name} has edit permission: ${user1.hasEditPermission()}');
  print('${user2.name} has edit permission: ${user2.hasEditPermission()}');
  print('${user3.name} has edit permission: ${user3.hasEditPermission()}');
}
