import 'package:flutter_test/flutter_test.dart';
import 'package:tic_tac_toe/models/board.dart';
import 'package:tic_tac_toe/models/bot.dart';

void main() {
  group('Board Logic Tests', () {
    late Board board;

    setUp(() {
      board = Board();
    });

    test('Initial state should be empty', () {
      expect(board.squares.every((cell) => cell == null), isTrue);
      expect(board.currentPlayer, Player.X);
      expect(board.winner, isNull);
      expect(board.isDraw, isFalse);
    });

    test('First move should work', () {
      expect(board.makeMove(0), isTrue);
      expect(board.squares[0], Player.X);
      expect(board.currentPlayer, Player.O);
    });

    test('Moving on occupied square should return false', () {
      board.makeMove(0);
      expect(board.makeMove(0), isFalse);
      expect(board.squares[0], Player.X);
      expect(board.currentPlayer, Player.O);
    });

    test('Horizontal win (Row 0)', () {
      board.makeMove(0); // X
      board.makeMove(3); // O
      board.makeMove(1); // X
      board.makeMove(4); // O
      board.makeMove(2); // X - WIN
      expect(board.winner, Player.X);
      expect(board.makeMove(5), isFalse); // Should not allow more moves
    });

    test('wouldWin should correctly predict win', () {
      board.makeMove(0); // X
      board.makeMove(3); // O
      board.makeMove(1); // X
      board.makeMove(4); // O

      // If X moves at 2, they win
      expect(board.wouldWin(2, Player.X), isTrue);
      // If O moves at 2, they don't win (yet)
      expect(board.wouldWin(2, Player.O), isFalse);

      // If O moves at 5, they win
      board.makeMove(6); // X (random move)
      expect(board.wouldWin(5, Player.O), isTrue);
    });

    test('Reset works', () {
      board.makeMove(0);
      board.makeMove(1);
      board.reset();
      expect(board.squares.every((cell) => cell == null), isTrue);
      expect(board.currentPlayer, Player.X);
      expect(board.winner, isNull);
      expect(board.isDraw, isFalse);
    });
  });

  group('Bot Logic Tests', () {
    late Board board;

    setUp(() {
      board = Board();
    });

    test('Medium bot should block opponent win', () {
      final bot = Bot(level: GameLevel.medium);
      board.makeMove(0); // X
      board.makeMove(3); // O
      board.makeMove(1); // X

      // O's turn. X is about to win at 2.
      int move = bot.makeMove(board);
      expect(move, 2);
    });

    test('Hard bot should prioritize winning', () {
      final bot = Bot(level: GameLevel.hard);
      board.makeMove(0); // X
      board.makeMove(3); // O
      board.makeMove(1); // X
      board.makeMove(4); // O

      // X's turn. X can win at 2.
      int move = bot.makeMove(board);
      expect(move, 2);
    });

    test('Hard bot should block if cannot win', () {
      final bot = Bot(level: GameLevel.hard);
      board.makeMove(0); // X
      board.makeMove(3); // O
      board.makeMove(1); // X

      // Let's say it's O's turn (bot plays O)
      board.currentPlayer = Player.O;
      int move = bot.makeMove(board);
      expect(move, 2); // Block X at 2
    });
  });
}
