import 'package:flutter/material.dart';
import '../services/api_service.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _doLogin() async {
    setState(() => _loading = true);
    final result = await ApiService().login(_userCtrl.text, _passCtrl.text);
    if (result.containsKey('token')) {
      await ApiService().saveToken(result['token']);
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() => _error = 'Login failed!');
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: _userCtrl, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: _passCtrl, decoration: InputDecoration(labelText: "Password"), obscureText: true),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _loading ? null : _doLogin, child: Text("Login")),
            TextButton(onPressed: () => Navigator.pushReplacementNamed(context, '/register'), child: Text("Register here")),
            if (_error != null) Text(_error!, style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
