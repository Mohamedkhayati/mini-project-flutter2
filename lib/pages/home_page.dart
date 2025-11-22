import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HomePage extends StatelessWidget {
  Future<void> _logout(BuildContext context) async {
    await ApiService().removeToken();
    Navigator.pushReplacementNamed(context, "/login");
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text("Football App"),
      actions: [
        IconButton(
          icon: Icon(Icons.exit_to_app),
          onPressed: () => _logout(context),
        )
      ],
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/teams'),
              child: Text("Teams")),
          ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/players'),
              child: Text("Players")),
          ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/matches'),
              child: Text("Matches")),
        ],
      ),
    ),
  );
}
