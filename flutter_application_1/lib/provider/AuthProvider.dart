// AuthProvider
import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/Auth.dart';
import 'package:flutter_application_1/services/AuthServices.dart';

class AuthProvider extends ChangeNotifier {
  Auth? Model;
  Future<void> SiginUp({
    required String email,
    required String password,
    required String name,
    required String phoneNumber,
  }) async {
    Model = await AuthServices().SignUp(
      name: name,
      phoneNumber: phoneNumber,
      email: email,
      password: password,
    );
  }

  Future<void> SignIns({
    required String email,
    required String password,
  }) async { 
    Model = await AuthServices().SignIN(email, password);
  }
}
