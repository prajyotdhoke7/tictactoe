import 'package:flutter/material.dart';
import 'game_screen.dart';

class PlayerEntryScreen extends StatefulWidget {
  const PlayerEntryScreen({super.key});

  @override
  State<PlayerEntryScreen> createState() => _PlayerEntryScreenState();
}

class _PlayerEntryScreenState extends State<PlayerEntryScreen> {
  final TextEditingController playerXController = TextEditingController();
  final TextEditingController playerOController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    playerXController.dispose();
    playerOController.dispose();
    super.dispose();
  }

  void _startGame() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => GameScreen(
            playerXName: playerXController.text.trim(),
            playerOName: playerOController.text.trim(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enter Player Names')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: playerXController,
                decoration: const InputDecoration(
                  labelText: 'Player X Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? 'Enter name' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: playerOController,
                decoration: const InputDecoration(
                  labelText: 'Player O Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? 'Enter name' : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _startGame,
                child: const Text('Start Game'),
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
