import 'package:flutter/material.dart';
import 'pages/welcome_page.dart';
import 'pages/phone_page.dart';
import 'pages/otp_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: "/",
    routes: {
      "/": (context) => WelcomePage(),
      "/phone": (context) => PhoneInputPage(),

      "/otp": (context) => OtpPage(),
      "/profile": (context) => ProfilePage(),
    },
  ));
}
