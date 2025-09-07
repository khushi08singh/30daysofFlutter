import 'package:flutter/material.dart';
import 'package:flutter_basics2/pages/home_page.dart';
import 'package:flutter_basics2/pages/login_page.dart';
import 'package:flutter_basics2/utils/routes.dart';
import 'package:flutter_basics2/widgets/themes.dart'; // Added import

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      // Use system theme

      // Light and Dark themes from MyTheme
      theme: MyTheme.lightTheme(),
      darkTheme: MyTheme.darkTheme(),

      // Routes
      initialRoute: MyRoutes.homeRoute,
      routes: {
        "/": (context) => LoginPage(),
        MyRoutes.homeRoute: (context) => HomePage(),
        MyRoutes.loginRoute: (context) => LoginPage(),
      },
    );
  }
}
