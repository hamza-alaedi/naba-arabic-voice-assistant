class SignupParams {
  final String first_name;
  final String last_name;
  final String email;
  final String password;
  SignupParams(
      {required this.first_name,
      required this.last_name,
      required this.email,
      required this.password});
  Map<String, dynamic> toJson() {
    return {
      'first_name': first_name,
      'last_name': last_name,
      'email': email,
      'password': password,
    };
  }
}

class LoginParams {
  final String email;
  final String password;
  LoginParams({required this.email, required this.password});
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}
