import 'dart:async';
import 'package:tic_tac_tao/model/player.dart';

import 'tic_tac_toe_event.dart';
import 'tic_tac_toe_state.dart';


class TicTacToeBloc {
  late TicTacToeState _state;
  final _stateController = StreamController<TicTacToeState>.broadcast();
  final _eventController = StreamController<TicTacToeEvent>();

  TicTacToeBloc() {
    _state = TicTacToeState.initial();
    _eventController.stream.listen(_mapEventToState);
  }

  Stream<TicTacToeState> get state => _stateController.stream;

  void dispatch(TicTacToeEvent event) {
    _eventController.sink.add(event);
  }

  void _mapEventToState(TicTacToeEvent event) {
    if (event is CellTappedEvent) {
      _handleCellTapped(event.index);
    } else if (event is RestartEvent) {
      _state = TicTacToeState.initial();
      _stateController.sink.add(_state);
    }
  }

  void _handleCellTapped(int index) {
    if (_state.board[index] != Player.none || _state.gameStatus != 'ongoing') {
      return;
    }

    var newBoard = List<String>.from(_state.board);
    newBoard[index] = _state.currentPlayer;

    var winnerIndices = _checkWinner(newBoard);
    if (winnerIndices.isNotEmpty) {
      _state = _state.copyWith(
        board: newBoard,
        gameStatus: 'win',
        winningIndices: winnerIndices,
      );
    } else if (!newBoard.contains(Player.none)) {
      _state = _state.copyWith(
        board: newBoard,
        gameStatus: 'draw',
      );
    } else {
      String nextPlayer = _state.currentPlayer == Player.X ? Player.O : Player.X;
      _state = _state.copyWith(
        board: newBoard,
        currentPlayer: nextPlayer,
      );
    }

    _stateController.sink.add(_state);
  }

  List<int> _checkWinner(List<String> board) {
    List<List<int>> winningCombinations = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8], // rows
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8], // columns
      [0, 4, 8],
      [2, 4, 6], // diagonals
    ];

    for (var combo in winningCombinations) {
      String first = board[combo[0]];
      if (first != Player.none &&
          first == board[combo[1]] &&
          first == board[combo[2]]) {
        return combo;
      }
    }
    return [];
  }

  void dispose() {
    _stateController.close();
    _eventController.close();
  }
}
