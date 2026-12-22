import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trek_bikes_app/member.dart';

class SessionHelper {
  static Future<bool> save(Member member) async {
    try {
      SharedPreferences shared = await SharedPreferences.getInstance();
      await shared.setString('memberId', member.id);
      await shared.setString('role', member.roleName!);
      await shared.setString('email', member.email);
      return true;
    } catch (ex) {
      debugPrint(ex.toString());
      return false;
    }
  }

  static Future<String?> get memberId async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    return shared.getString('memberId');
  }

  static Future<String?> get role async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    return shared.getString('role');
  }

  static Future<String?> get email async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    return shared.getString('email');
  }

  static Future<void> delete() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    shared.clear();
  }
}
