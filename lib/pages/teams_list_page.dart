import 'package:flutter/material.dart';
import '../services/api_service.dart';

class TeamsListPage extends StatefulWidget {
  @override
  State<TeamsListPage> createState() => _TeamsListPageState();
}

class _TeamsListPageState extends State<TeamsListPage> {
  late Future<List<dynamic>> _teamsFuture;
  final _nameCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();

  Future<void> _refreshTeams() async {
    setState(() {
      _teamsFuture = ApiService().getTeams();
    });
  }

  Future<void> _addTeam() async {
    final success = await ApiService().addTeam(_nameCtrl.text, _cityCtrl.text);
    if (success) {
      _nameCtrl.clear();
      _cityCtrl.clear();
      _refreshTeams();
    }
  }

  Future<void> _deleteTeam(int id) async {
    final success = await ApiService().deleteTeam(id);
    if (success) _refreshTeams();
  }

  @override
  void initState() {
    super.initState();
    _teamsFuture = ApiService().getTeams();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Teams")),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                  child: TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: "Name"))),
              SizedBox(width: 8),
              Expanded(
                  child: TextField(controller: _cityCtrl, decoration: InputDecoration(labelText: "City"))),
              IconButton(icon: Icon(Icons.add), onPressed: _addTeam)
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<dynamic>>(
            future: _teamsFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
              final teams = snapshot.data!;
              return ListView.builder(
                itemCount: teams.length,
                itemBuilder: (_, i) => ListTile(
                  title: Text(teams[i]['name']),
                  subtitle: Text(teams[i]['city']),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteTeam(teams[i]['id']),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
