import 'package:flutter/material.dart';
import 'package:login_page/login_screen.dart';
import 'splash_screen.dart'; 

void main() {
  runApp(MaterialApp(
    title: 'Simple login page',
    debugShowCheckedModeBanner: false,
    home: SplashScreen(),
    routes: {
      '/login': (context) => LoginScreen(), 
    },
  ));
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
