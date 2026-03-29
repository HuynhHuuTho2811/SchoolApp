// demo/models/user.dart
class User {
  final int? id;
  final String username;
  final String password;

  User({this.id, required this.username, required this.password});

  // Chuyển đổi User thành Map để lưu vào cơ sở dữ liệu
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password': password,
    };
  }


  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as int, // Kiểm tra kiểu dữ liệu
      username: map['username'] as String,
      password: map['password'] as String,
    );
  }
}
