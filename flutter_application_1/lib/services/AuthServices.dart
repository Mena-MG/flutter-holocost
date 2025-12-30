import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/Auth.dart';

class AuthServices {
  Future<Auth> SignUp({
    required String email,
    required String password,
    required String name,
    required String phoneNumber,
  }) async {
    Response res = await Dio().post(
      'https://librarysystemflutterteam.runasp.net/api/Registration/SignUp',
      data: {
        "name": name,
        "phoneNumber": phoneNumber,
        "email": email,
        "password": password,
      },
    );
    return Auth.fromJson(res.data);
  }

  Future<Auth> SignIN(String email, String password) async {
    Response res = await Dio().post(
      "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
      data: {"email": email, "password": password},
    );
    return Auth.fromJson(res.data);
  }
}
