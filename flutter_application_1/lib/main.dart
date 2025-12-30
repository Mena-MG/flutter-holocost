// main
import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/LoginPage.dart';
import 'package:flutter_application_1/pages/Signup.dart';
import 'package:flutter_application_1/provider/CountryProvider.dart';
import 'package:flutter_application_1/provider/AuthProvider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => CountryProvider()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Signup()),
    );
  }
}
