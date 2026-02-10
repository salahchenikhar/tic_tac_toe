enum Player { X, O }

class Board {
  List<Player?> squares = List.generate(9, (_) => null);
  Player currentPlayer = Player.X;
  List<int> lastMove = [];
  Player? winner;
  bool isDraw = false;

  bool get isGameOver => winner != null || isDraw;

  String playerToString(Player? player) {
    return player == Player.X
        ? "X"
        : player == Player.O
        ? "O"
        : " ";
  }

  List<String> get boardState {
    return squares.map((player) => playerToString(player)).toList();
  }

  bool makeMove(int index) {
    if (index < 0 || index >= 9 || squares[index] != null || isGameOver) {
      return false;
    }

    squares[index] = currentPlayer;
    lastMove.add(index);
    _checkWinner();

    if (!isGameOver) {
      currentPlayer = (currentPlayer == Player.X) ? Player.O : Player.X;
    }

    return true;
  }

  void undoMove() {
    if (lastMove.isNotEmpty) {
      bool wasGameOver = isGameOver;
      squares[lastMove.last] = null;
      lastMove.removeLast();
      winner = null;
      isDraw = false;

      // If the game wasn't over, the turn had been flipped, so flip it back.
      // If the game WAS over, the turn hadn't been flipped yet, so keep it.
      if (!wasGameOver) {
        currentPlayer = (currentPlayer == Player.X) ? Player.O : Player.X;
      }
    }
  }

  void _checkWinner() {
    const winPatterns = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // Rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // Columns
      [0, 4, 8], [2, 4, 6], // Diagonals
    ];

    for (var pattern in winPatterns) {
      if (squares[pattern[0]] != null &&
          squares[pattern[0]] == squares[pattern[1]] &&
          squares[pattern[0]] == squares[pattern[2]]) {
        winner = squares[pattern[0]];
        return;
      }
    }

    if (!squares.contains(null)) {
      isDraw = true;
    }
  }

  bool wouldWin(int index, Player player) {
    if (index < 0 || index >= 9 || squares[index] != null) return false;

    // Temporarily make the move
    squares[index] = player;
    bool wins = false;

    const winPatterns = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // Rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // Columns
      [0, 4, 8], [2, 4, 6], // Diagonals
    ];

    for (var pattern in winPatterns) {
      if (squares[pattern[0]] == player &&
          squares[pattern[1]] == player &&
          squares[pattern[2]] == player) {
        wins = true;
        break;
      }
    }

    // Undo the move
    squares[index] = null;
    return wins;
  }

  void reset() {
    squares = List.generate(9, (_) => null);
    currentPlayer = Player.X;
    winner = null;
    isDraw = false;
  }
}
