import '../models/user_model.dart';

class AuthController {

  bool login(UserModel user) {
    if (user.email == "admin@gmail.com" &&
        user.password == "1234") {
      return true;
    }
    return false;
  }
}