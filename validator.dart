mixin Validator {
  bool isEmailValid(String email) {
    return email.contains('@') && email.contains('.');
  }

  bool isPasswordStrong(String password) {
    return password.length > 8;
  }
}

class UserSignup with Validator {
  void validate(String email, String password) {
    print('Email: $email');
    print('Valid email: ${isEmailValid(email)}');
    print('Password: $password');
    print('Strong password: ${isPasswordStrong(password)}');
  }
}

void main() {
  var signup = UserSignup();

  signup.validate('test@example.com', 'mypassword123');
  print('---');
  signup.validate('invalidEmail', 'short');
}
