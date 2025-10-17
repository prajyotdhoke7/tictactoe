import 'package:tic_tac_tao/model/player.dart';

class TicTacToeState {
  List<String> board;
  String currentPlayer;
  String gameStatus; // "ongoing", "draw", "win"
  List<int> winningIndices;

  TicTacToeState({
    required this.board,
    required this.currentPlayer,
    required this.gameStatus,
    required this.winningIndices,
  });

  TicTacToeState.initial()
      : board = List.filled(9, Player.none),
        currentPlayer = Player.X,
        gameStatus = 'ongoing',
        winningIndices = [];

  TicTacToeState copyWith({
    List<String>? board,
    String? currentPlayer,
    String? gameStatus,
    List<int>? winningIndices,
  }) {
    return TicTacToeState(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      gameStatus: gameStatus ?? this.gameStatus,
      winningIndices: winningIndices ?? this.winningIndices,
    );
  }
}
