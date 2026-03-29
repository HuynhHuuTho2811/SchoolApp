import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:school_app/demo/models/database_provider.dart';
import 'package:school_app/demo/screens/auth/login_screen.dart';
import 'package:school_app/demo/screens/auth/signup_screen.dart';
import 'package:school_app/demo/screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => DatabaseProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: LoginScreen.routeName,
      // Chuyển đến màn hình đăng nhập đầu tiên
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        SignupScreen.routeName: (_) => SignupScreen(),
        HomeScreen.name: (_) => const HomeScreen(),
      },
    );
  }
}