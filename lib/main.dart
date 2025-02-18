import 'package:flutter/material.dart';
import 'package:vampire_controller/pages/character_create.dart';
import 'package:vampire_controller/pages/character_list.dart';
import 'package:vampire_controller/utils/AppRoutes.dart';
import 'pages/player_status.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Player Admin',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routes: {
        AppRoutes.HOME: (_) => CharacterListPage(),
        AppRoutes.CHARACTER_STATUS: (_) => PlayerStatus(),
        AppRoutes.CREATE_CHARACTER: (_) => CharacterCreatePage(),
      },
    );
  }
}
