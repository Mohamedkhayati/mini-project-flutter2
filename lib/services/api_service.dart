import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();
  final String baseUrl = "http://10.0.2.2:8080/api"; // change to your backend
  final storage = FlutterSecureStorage();

  Future<String?> getToken() => storage.read(key: 'jwt');
  Future<void> saveToken(String token) => storage.write(key: 'jwt', value: token);
  Future<void> removeToken() => storage.delete(key: 'jwt');

  Future<Map<String, dynamic>> register(String username, String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'email': email, 'password': password}),
    );
    return jsonDecode(res.body);
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    return jsonDecode(res.body);
  }

  Future<List<dynamic>> getTeams() async {
    final jwt = await getToken();
    final res = await http.get(
      Uri.parse('$baseUrl/teams'),
      headers: {'Authorization': 'Bearer $jwt'},
    );
    return jsonDecode(res.body);
  }

  Future<bool> addTeam(String name, String city) async {
    final jwt = await getToken();
    final res = await http.post(
      Uri.parse('$baseUrl/teams'),
      headers: {'Authorization': 'Bearer $jwt', 'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'city': city}),
    );
    return res.statusCode == 200 || res.statusCode == 201;
  }

  Future<bool> deleteTeam(int id) async {
    final jwt = await getToken();
    final res = await http.delete(
      Uri.parse('$baseUrl/teams/$id'),
      headers: {'Authorization': 'Bearer $jwt'},
    );
    return res.statusCode == 200;
  }

  Future<List<dynamic>> getPlayers() async {
    final jwt = await getToken();
    final res = await http.get(
      Uri.parse('$baseUrl/players'),
      headers: {'Authorization': 'Bearer $jwt'},
    );
    return jsonDecode(res.body);
  }

  Future<bool> addPlayer(String name, int age, int teamId) async {
    final jwt = await getToken();
    final res = await http.post(
      Uri.parse('$baseUrl/players'),
      headers: {'Authorization': 'Bearer $jwt', 'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'age': age, 'team': {'id': teamId}}),
    );
    return res.statusCode == 200 || res.statusCode == 201;
  }

  Future<bool> deletePlayer(int id) async {
    final jwt = await getToken();
    final res = await http.delete(
      Uri.parse('$baseUrl/players/$id'),
      headers: {'Authorization': 'Bearer $jwt'},
    );
    return res.statusCode == 200;
  }

  // Matches endpoints
  Future<List<dynamic>> getMatches() async {
    final jwt = await getToken();
    final res = await http.get(
      Uri.parse('$baseUrl/matches'),
      headers: {'Authorization': 'Bearer $jwt'},
    );
    return jsonDecode(res.body);
  }

  Future<bool> addMatch(int homeTeamId, int awayTeamId, String date, int homeScore, int awayScore) async {
    final jwt = await getToken();
    final res = await http.post(
      Uri.parse('$baseUrl/matches'),
      headers: {'Authorization': 'Bearer $jwt', 'Content-Type': 'application/json'},
      body: jsonEncode({
        'homeTeam': {'id': homeTeamId},
        'awayTeam': {'id': awayTeamId},
        'date': date,
        'homeScore': homeScore,
        'awayScore': awayScore
      }),
    );
    return res.statusCode == 200 || res.statusCode == 201;
  }

  Future<bool> deleteMatch(int id) async {
    final jwt = await getToken();
    final res = await http.delete(
      Uri.parse('$baseUrl/matches/$id'),
      headers: {'Authorization': 'Bearer $jwt'},
    );
    return res.statusCode == 200;
  }
}
