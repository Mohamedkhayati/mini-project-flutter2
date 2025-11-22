import 'package:flutter/material.dart';
import '../services/api_service.dart';

class PlayerListPage extends StatefulWidget {
  @override
  State<PlayerListPage> createState() => _PlayerListPageState();
}

class _PlayerListPageState extends State<PlayerListPage> {
  late Future<List<dynamic>> _playersFuture;
  late Future<List<dynamic>> _teamsFuture;
  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  int? _selectedTeamId;

  Future<void> _refreshPlayers() async {
    setState(() {
      _playersFuture = ApiService().getPlayers();
      _teamsFuture = ApiService().getTeams();
    });
  }

  Future<void> _addPlayer() async {
    if (_selectedTeamId != null) {
      final success = await ApiService().addPlayer(_nameCtrl.text, int.tryParse(_ageCtrl.text) ?? 0, _selectedTeamId!);
      if (success) {
        _nameCtrl.clear();
        _ageCtrl.clear();
        _refreshPlayers();
      }
    }
  }

  Future<void> _deletePlayer(int id) async {
    final success = await ApiService().deletePlayer(id);
    if (success) _refreshPlayers();
  }

  @override
  void initState() {
    super.initState();
    _refreshPlayers();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Players")),
    body: Column(
      children: [
        FutureBuilder<List<dynamic>>(
            future: _teamsFuture,
            builder: (context, teamsSnap) {
              final teamList = teamsSnap.data ?? [];
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                        child: TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: "Name"))),
                    SizedBox(width: 8),
                    Expanded(
                        child: TextField(controller: _ageCtrl, decoration: InputDecoration(labelText: "Age"), keyboardType: TextInputType.number)),
                    SizedBox(width: 8),
                    DropdownButton<int>(
                      value: _selectedTeamId,
                      hint: Text("Team"),
                      items: teamList
                          .map<DropdownMenuItem<int>>((t) => DropdownMenuItem(
                          value: t['id'], child: Text(t['name'])))
                          .toList(),
                      onChanged: (v) => setState(() => _selectedTeamId = v),
                    ),
                    IconButton(icon: Icon(Icons.add), onPressed: _addPlayer)
                  ],
                ),
              );
            }),
        Expanded(
          child: FutureBuilder<List<dynamic>>(
            future: _playersFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
              final players = snapshot.data!;
              return ListView.builder(
                itemCount: players.length,
                itemBuilder: (_, i) => ListTile(
                  title: Text(players[i]['name']),
                  subtitle: Text("Age: ${players[i]['age']} - Team: ${players[i]['team'] != null ? players[i]['team']['name'] : 'N/A'}"),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deletePlayer(players[i]['id']),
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
