import 'package:flutter/material.dart';
import 'package:tic_tac_tao/widget/board.dart';
import '../bloc/tic_tac_toe_bloc.dart';
import '../bloc/tic_tac_toe_event.dart';
import '../bloc/tic_tac_toe_state.dart';


class GameScreen extends StatefulWidget {
  final String playerXName;
  final String playerOName;

  const GameScreen({
    super.key,
    required this.playerXName,
    required this.playerOName,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  late TicTacToeBloc bloc;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    bloc = TicTacToeBloc();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    bloc.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic Tac Toe'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: StreamBuilder<TicTacToeState>(
          stream: bloc.state,
          initialData: TicTacToeState.initial(),
          builder: (context, snapshot) {
            final state = snapshot.data!;
            String displayText;

            if (state.gameStatus == 'ongoing') {
              displayText =
                  'Current Player: ${state.currentPlayer == 'X' ? widget.playerXName : widget.playerOName}';
            } else if (state.gameStatus == 'draw') {
              displayText = 'Game Draw!';
            } else {
              // Start the winning animation
              _animationController.repeat(reverse: true);
              displayText =
                  'Winner: ${state.currentPlayer == 'X' ? widget.playerXName : widget.playerOName}!';
            }

            return Column(
              children: [
                Text(
                  displayText,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Board(
                    board: state.board,
                    winningIndices: state.winningIndices,
                    onCellTapped: (index) {
                      if (state.gameStatus == 'ongoing') {
                        bloc.dispatch(CellTappedEvent(index));
                      }
                    },
                    highlightAnimation:
                        state.gameStatus == 'win' ? _animationController : null,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    _animationController.reset();
                    bloc.dispatch(RestartEvent());
                  },
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('Restart'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
