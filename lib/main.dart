import 'package:first_project/pages/login.dart';
import 'package:first_project/pages/productes.dart';
import 'package:first_project/pages/signup.dart';
import 'package:first_project/pages/welcome.dart';
import 'package:first_project/pages/wishlist.dart';
import 'package:first_project/pages/wishlist2.dart';
import 'package:first_project/pages/wishlist3.dart';
import 'package:first_project/profile.dart';
import 'package:first_project/viewproduct.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),

      initialRoute: "/",
      routes: {
        "/" : (context) => const Welcome(),
        "/Login" : (context) => const Login(),
        "/Signup" : (context) => const Signup(),
        "/Wishlist" : (context) => const Wishlist(),
        "/Wishlist2" : (context) => const Wishlist2(),
        "/Wishlist3" : (context) => const Wishlist3(),
        "/Productes" : (context) => const Productes(),
        "/Profile" : (context) => const Profile(),
        '/Viewproduct': (context) => ViewProduct(
          productName: 'Test Product',
          category: 'Makeup',
          price: '19.99',
          imagePath: 'assets/images/Frame 396.png',
        ),
      },
    );
  }
}



