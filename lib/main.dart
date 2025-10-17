import 'package:flutter/material.dart';
import 'package:tic_tac_tao/view/player_entry_screen.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tic Tac Toe',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const PlayerEntryScreen(),
    );
  }
}
