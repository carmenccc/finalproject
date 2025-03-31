class UserModel {
  String username;
  String password;
  bool isLoggedIn;
  String errorMessage;
  String userBio;

  UserModel(
      {this.username = '',
      this.password = '',
      this.isLoggedIn = false,
      this.errorMessage = '',
      this.userBio = ''});
}
