import 'dart:math';

import 'package:tic_tac_toe/models/board.dart';

enum GameLevel { easy, medium, hard }

class Bot {
  final GameLevel level;
  Bot({required this.level});

  int makeMove(Board board) {
    switch (level) {
      case GameLevel.easy:
        return _easyMove(board);
      case GameLevel.medium:
        return _mediumMove(board);
      case GameLevel.hard:
        return _hardMove(board);
    }
  }

  List<int> availableMoves(Board board) {
    return board.squares
        .asMap()
        .entries
        .where((entry) => entry.value == null)
        .map((entry) => entry.key)
        .toList();
  }

  int _easyMove(Board board) {
    final moves = availableMoves(board);
    if (moves.isEmpty) return -1;
    return moves[Random().nextInt(moves.length)];
  }

  int _mediumMove(Board board) {
    final moves = availableMoves(board);
    if (moves.isEmpty) return -1;

    // Try to block opponent
    final opponent = (board.currentPlayer == Player.X) ? Player.O : Player.X;
    for (int move in moves) {
      if (board.wouldWin(move, opponent)) {
        return move;
      }
    }

    // Otherwise random
    return _easyMove(board);
  }

  int _hardMove(Board board) {
    final moves = availableMoves(board);
    if (moves.isEmpty) return -1;

    // 1. Try to win
    for (int move in moves) {
      if (board.wouldWin(move, board.currentPlayer)) {
        return move;
      }
    }

    // 2. Try to block (same logic as medium)
    final opponent = (board.currentPlayer == Player.X) ? Player.O : Player.X;
    for (int move in moves) {
      if (board.wouldWin(move, opponent)) {
        return move;
      }
    }

    // 3. Otherwise random
    return _easyMove(board);
  }
}
