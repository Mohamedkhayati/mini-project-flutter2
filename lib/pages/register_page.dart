import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _userCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _doRegister() async {
    setState(() => _loading = true);
    final result = await ApiService().register(_userCtrl.text, _emailCtrl.text, _passCtrl.text);
    if (result.containsKey('token')) {
      await ApiService().saveToken(result['token']);
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() => _error = 'Register failed!');
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: _userCtrl, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: _emailCtrl, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: _passCtrl, decoration: InputDecoration(labelText: "Password"), obscureText: true),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _loading ? null : _doRegister, child: Text("Register")),
            TextButton(onPressed: () => Navigator.pushReplacementNamed(context, '/login'), child: Text("Already have an account? Login")),
            if (_error != null) Text(_error!, style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
