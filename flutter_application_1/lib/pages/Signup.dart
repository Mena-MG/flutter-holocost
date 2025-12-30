// Signuppage

import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/CountryPage.dart';
import 'package:flutter_application_1/pages/LoginPage.dart';
import 'package:flutter_application_1/provider/AuthProvider.dart';
import 'package:flutter_application_1/widget/Customtext.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController name = TextEditingController();
  GlobalKey<FormState> Ky = GlobalKey();
  Signup({super.key});

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("SignUp", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 230, 88, 88),
      ),
      body: Form(
        key: Ky,
        child: Column(
          children: [
            SizedBox(height: 10),

            Icon(
              Icons.man_2,
              size: 100,
              color: const Color.fromARGB(255, 230, 88, 88),
            ),

            SizedBox(height: 100),
            Customtext(
              text: "Name",
              icon: Icons.person,
              controller: name,
              func: (val) {
                if (val!.isEmpty)
                  return "please fill the field";
                else
                  return null;
              },
            ),
            SizedBox(height: 20),
            Customtext(
              text: "Email",
              icon: Icons.account_circle,
              controller: email,
              func: (val) {
                if (val!.isEmpty)
                  return "please fill the field";
                else if (!val.contains("@"))
                  return "must be in email form";
                else
                  return null;
              },
            ),
            SizedBox(height: 20),
            Customtext(
              text: "phone",
              icon: Icons.phone,
              controller: phone,
              func: (val) {
                if (val!.isEmpty)
                  return "please fill the field";
                else
                  return null;
              },
            ),
            SizedBox(height: 20),
            Customtext(
              text: "Password",
              icon: Icons.lock,
              controller: password,
              func: (val) {
                if (val!.isEmpty)
                  return "please fill the field";
                else if (val.length < 6)
                  return "must be at least 6";
                else
                  return null;
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (Ky.currentState!.validate()) {
                  await authProvider.SiginUp(
                    name: name.text,
                    phoneNumber: phone.text,
                    email: email.text,
                    password: password.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${authProvider.Model!.message}")),
                  );
                  if (authProvider.Model!.statusCode == true) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  }
                }
              },
              child: Text("SignUp", style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 230, 88, 88),
              ),
            ),
            SizedBox(height: 20),
            Text("Already have an account?"),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              child: Text(
                "Login",
                style: TextStyle(color: const Color.fromARGB(255, 230, 88, 88)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
