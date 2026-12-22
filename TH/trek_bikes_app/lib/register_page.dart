import 'package:bcrypt/bcrypt.dart';
import 'package:flutter/material.dart';
import 'package:trek_bikes_app/helper.dart';
import 'package:trek_bikes_app/member.dart';
import 'package:trek_bikes_app/member_repository.dart';
import 'package:trek_bikes_app/role.dart';
import 'package:trek_bikes_app/role_repository.dart';

class RegisterPage extends StatefulWidget {
  final String _title;
  const RegisterPage({super.key, required this._title});

  @override
  State<StatefulWidget> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _givenNameController = TextEditingController();
  final _surnameController = TextEditingController();
  String? _error;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget._title)),
      body: Form(
        child: Column(
          children: [
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: 'Password'),
            ),
            TextFormField(
              controller: _givenNameController,
              decoration: InputDecoration(labelText: 'GivenName'),
            ),
            TextFormField(
              controller: _surnameController,
              decoration: InputDecoration(labelText: 'surname'),
            ),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _onCancel,
                  label: Text('Cancel'),
                  icon: Icon(Icons.cancel),
                ),
                ElevatedButton.icon(
                  onPressed: _onRegister,
                  label: Text('Register'),
                  icon: Icon(Icons.save),
                ),
              ],
            ),
            if (_error != null) Text(_error!),
          ],
        ),
      ),
    );
  }

  void _onCancel() async {
    Navigator.pop(context, false);
  }

  void _onRegister() async {
    Role? role = await RoleRepository.getRoleByName('member');
    if (role == null) return;
    String password = BCrypt.hashpw(
      _passwordController.text.trim(),
      BCrypt.gensalt(),
    );
    Member obj = Member(
      id: Helper.randomString(32),
      roleId: role.id,
      roleName: null,
      email: _emailController.text.trim(),
      password: password,
      givenName: _givenNameController.text.trim(),
      surname: _surnameController.text.trim(),
    );

    int ret = await MemberRepository.add(obj);

    debugPrint('Error $ret');
    if (ret > 0) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Register Success")));
    } else {
      setState(() {
        _error = "Register Failed";
      });
    }
  }
}
