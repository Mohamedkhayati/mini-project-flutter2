import 'package:flutter/material.dart';
import '../services/api_service.dart';

class MatchListPage extends StatefulWidget {
  @override
  State<MatchListPage> createState() => _MatchListPageState();
}

class _MatchListPageState extends State<MatchListPage> {
  late Future<List<dynamic>> _matchesFuture;
  late Future<List<dynamic>> _teamsFuture;
  int? _homeTeamId;
  int? _awayTeamId;
  final _dateCtrl = TextEditingController();
  final _homeScoreCtrl = TextEditingController();
  final _awayScoreCtrl = TextEditingController();

  Future<void> _refreshMatches() async {
    setState(() {
      _matchesFuture = ApiService().getMatches();
      _teamsFuture = ApiService().getTeams();
    });
  }

  Future<void> _addMatch() async {
    if (_homeTeamId != null && _awayTeamId != null && _homeTeamId != _awayTeamId) {
      final ok = await ApiService().addMatch(
          _homeTeamId!, _awayTeamId!, _dateCtrl.text,
          int.tryParse(_homeScoreCtrl.text) ?? 0,
          int.tryParse(_awayScoreCtrl.text) ?? 0
      );
      if (ok) {
        _dateCtrl.clear();
        _homeScoreCtrl.clear();
        _awayScoreCtrl.clear();
        _refreshMatches();
      }
    }
  }

  Future<void> _deleteMatch(int id) async {
    final success = await ApiService().deleteMatch(id);
    if (success) _refreshMatches();
  }

  @override
  void initState() {
    super.initState();
    _refreshMatches();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Matches")),
    body: Column(
      children: [
        FutureBuilder<List<dynamic>>(
          future: _teamsFuture,
          builder: (context, snap) {
            final teams = snap.data ?? [];
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  DropdownButton<int>(
                    value: _homeTeamId,
                    hint: Text("Home"),
                    items: teams
                        .map<DropdownMenuItem<int>>((t) =>
                        DropdownMenuItem(value: t['id'], child: Text(t['name'])))
                        .toList(),
                    onChanged: (v) => setState(() => _homeTeamId = v),
                  ),
                  DropdownButton<int>(
                    value: _awayTeamId,
                    hint: Text("Away"),
                    items: teams
                        .map<DropdownMenuItem<int>>((t) =>
                        DropdownMenuItem(value: t['id'], child: Text(t['name'])))
                        .toList(),
                    onChanged: (v) => setState(() => _awayTeamId = v),
                  ),
                  Expanded(
                      child: TextField(controller: _dateCtrl, decoration: InputDecoration(labelText: "YYYY-MM-DD"))),
                  Expanded(
                      child: TextField(controller: _homeScoreCtrl, decoration: InputDecoration(labelText: "Home Score"), keyboardType: TextInputType.number)),
                  Expanded(
                      child: TextField(controller: _awayScoreCtrl, decoration: InputDecoration(labelText: "Away Score"), keyboardType: TextInputType.number)),
                  IconButton(icon: Icon(Icons.add), onPressed: _addMatch)
                ],
              ),
            );
          },
        ),
        Expanded(
          child: FutureBuilder<List<dynamic>>(
            future: _matchesFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
              final matches = snapshot.data!;
              return ListView.builder(
                itemCount: matches.length,
                itemBuilder: (_, i) => ListTile(
                  title: Text("${matches[i]['homeTeam']['name']} vs ${matches[i]['awayTeam']['name']}"),
                  subtitle: Text("${matches[i]['date']} - ${matches[i]['homeScore']} : ${matches[i]['awayScore']}"),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteMatch(matches[i]['id']),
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
