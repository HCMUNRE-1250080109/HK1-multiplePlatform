import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';
import 'package:trek_bikes_app/cart_page.dart';
import 'package:trek_bikes_app/home_page.dart';
import 'package:trek_bikes_app/invoice_page.dart';
import 'package:trek_bikes_app/login_page.dart';
import 'package:trek_bikes_app/member_page.dart';
import 'package:trek_bikes_app/profile_page.dart';
import 'package:trek_bikes_app/register_page.dart';
import 'package:trek_bikes_app/role_page.dart';
import 'package:trek_bikes_app/details_page.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        "/": (context) => HomePage(title: 'Trek Bikes'),
        "/login": (context) => LoginPage(title: 'Login'),
        "/register": (context) => RegisterPage(title: 'Register'),
        "/role": (context) => RolePage(title: 'Role'),
        "/member": (context) => MemberPage(title: 'Member'),
        "/profile": (context) => ProfilePage(title: 'Profile'),
        "/details": (context) => DetailsPage(title: 'Detail'),
        "/cart": (context) => CartPage(title: 'Cart'),
        "/invoice": (context) => InvoicePage(title: 'Invoice'),
      },
    );
  }
}
