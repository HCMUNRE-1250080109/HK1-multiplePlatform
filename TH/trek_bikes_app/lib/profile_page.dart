import 'package:flutter/material.dart';
import 'package:trek_bikes_app/member.dart';
import 'package:trek_bikes_app/member_repository.dart';
import 'package:trek_bikes_app/session_helper.dart';

class ProfilePage extends StatefulWidget {
  final String _title;
  const ProfilePage({super.key, required this._title});
  @override
  State<StatefulWidget> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Member? _member;
  void _loadMember() async {
    String? memberId = await SessionHelper.memberId;
    if (memberId != null) {
      Member? obj = await MemberRepository.getMemberById(memberId);
      if (memberId != null) {
        setState(() {
          _member = obj;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _loadMember();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget._title)),

      body: Table(
        children: [
          TableRow(children: [Text('Id'), Text(_member!.id)]),
          TableRow(children: [Text('Email'), Text(_member!.email)]),
          TableRow(children: [Text('Given Name'), Text(_member!.givenName)]),
          TableRow(children: [Text('Surname'), Text(_member!.surname)]),
          TableRow(children: [Text('Role'), Text(_member!.roleName!)]),
        ],
      ),
    );
  }
}
