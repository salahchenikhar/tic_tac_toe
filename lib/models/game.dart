import 'package:tic_tac_toe/models/board.dart';
import 'package:tic_tac_toe/models/bot.dart';

enum GameMode { twoPlayers, bot }

class Game {
  final Board board = Board();
  Bot bot = Bot(level: GameLevel.easy);
  GameMode mode = GameMode.twoPlayers;

  Player? get winner => board.winner;
  bool get isGameOver => board.isGameOver;

  void reset() {
    board.reset();
  }

  void makeMove(int index) {
    board.makeMove(index);
    if (mode == GameMode.bot && !isGameOver) {
      bot.makeMove(board);
    }
  }

  void setMode(GameMode mode) {
    this.mode = mode;
    reset();
  }

  void setLevel(GameLevel level) {
    bot = Bot(level: level);
  }
}
