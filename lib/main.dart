import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/teams_list_page.dart';
import 'pages/player_list_page.dart';
import 'pages/match_list_page.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  initialRoute: '/login',
  routes: {
    '/login': (_) => LoginPage(),
    '/register': (_) => RegisterPage(),
    '/home': (_) => HomePage(),
    '/teams': (_) => TeamsListPage(),
    '/players': (_) => PlayerListPage(),
    '/matches': (_) => MatchListPage(),
  },
));
