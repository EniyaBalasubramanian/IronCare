/*import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(IronCareApp());
}

class IronCareApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IronCare',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      home: HomeScreen(),
    );
  }
}*/

import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(IronCareApp());
}

class IronCareApp extends StatelessWidget {
  const IronCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "IronCare",
      home: SplashScreen(),
    );
  }
}