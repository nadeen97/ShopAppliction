
import 'package:project_task/data/models/auth/user.dart';
//use in verification otp not in login
class LoginResponse {
  String? token;
  bool firstLogin=true;
  User? user;

  LoginResponse({this.token,required this.firstLogin, this.user});

  LoginResponse.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    firstLogin = json['first_login'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token'] = this.token;
    data['first_login'] = this.firstLogin;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}