class UserModel {
  String username;
  String password;

  UserModel({required this.username, required this.password});
}

List<UserModel> users = [
  UserModel(username: "thoriq", password: "233"),
  UserModel(username: "admin", password: "admin123"),
  UserModel(username: "user1", password: "password1"),
  UserModel(username: "user2", password: "password2"),
];
