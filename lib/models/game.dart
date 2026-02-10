import 'package:tic_tac_toe/models/board.dart';
import 'package:tic_tac_toe/models/bot.dart';

enum GameMode { twoPlayers, bot }

class Game {
  final Board board = Board();
  Bot bot = Bot(level: GameLevel.easy);
  GameMode mode = GameMode.bot;
  bool playerStartsAsX = true;

  Player? get winner => board.winner;
  bool get isGameOver => board.isGameOver;

  void reset() {
    board.reset();
    playerStartsAsX = !playerStartsAsX;
  }

  bool makeMove(int index) {
    return board.makeMove(index);
  }

  void undoMove() {
    if (mode == GameMode.bot) {
      if (board.lastMove.length >= 2) {
        board.undoMove(); // Undoes bot's response
        board.undoMove(); // Undoes human's last move
      } else if (board.lastMove.length == 1 && !playerStartsAsX) {
        reset();
      } else {
        board.undoMove();
      }
    } else {
      board.undoMove();
    }
  }

  void setMode(GameMode mode) {
    this.mode = mode;
    reset();
  }

  void setLevel(GameLevel level) {
    bot = Bot(level: level);
    reset();
  }
}
