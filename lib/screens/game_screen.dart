import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/Providers/game_provider.dart';
import 'package:tic_tac_toe/models/board.dart';
import 'package:tic_tac_toe/models/bot.dart';
import 'package:tic_tac_toe/models/game.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) => Consumer<GameProvider>(
                  builder: (context, provider, child) => Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: Colors.grey[600],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const Text(
                          "Settings",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildSettingRow(
                          label: "Mode",
                          child: DropdownButton<GameMode>(
                            dropdownColor: const Color(0xFF2C2C2C),
                            value: provider.gameMode,
                            underline: const SizedBox(),
                            icon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: Colors.white,
                            ),
                            onChanged: (value) {
                              provider.setMode(value!);
                            },
                            items: [
                              DropdownMenuItem(
                                value: GameMode.twoPlayers,
                                child: Text(
                                  "Two Players",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              DropdownMenuItem(
                                value: GameMode.bot,
                                child: Text(
                                  "Bot",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (provider.gameMode == GameMode.bot)
                          _buildSettingRow(
                            label: "Level",
                            child: DropdownButton<GameLevel>(
                              dropdownColor: const Color(0xFF2C2C2C),
                              value: provider.game.bot.level,
                              underline: const SizedBox(),
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.white,
                              ),
                              onChanged: (value) {
                                provider.setLevel(value!);
                              },
                              items: GameLevel.values.map((level) {
                                return DropdownMenuItem(
                                  value: level,
                                  child: Text(
                                    level.name[0].toUpperCase() +
                                        level.name.substring(1),
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              );
            },
            icon: Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text(
              gameProvider.game.isGameOver
                  ? gameProvider.game.winner == Player.X
                        ? "X Wins"
                        : gameProvider.game.winner == Player.O
                        ? "O Wins"
                        : "Draw"
                  : "${gameProvider.game.board.currentPlayer == Player.X ? "X" : "O"} Turn",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 48,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(0);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          bottom: BorderSide(color: Colors.white),
                          end: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[0],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(1);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          bottom: BorderSide(color: Colors.white),
                          end: BorderSide(color: Colors.white),
                          start: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[1],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(2);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          bottom: BorderSide(color: Colors.white),
                          start: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[2],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(3);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          bottom: BorderSide(color: Colors.white),
                          end: BorderSide(color: Colors.white),
                          top: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[3],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(4);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          bottom: BorderSide(color: Colors.white),
                          end: BorderSide(color: Colors.white),
                          top: BorderSide(color: Colors.white),
                          start: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[4],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(5);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          bottom: BorderSide(color: Colors.white),
                          top: BorderSide(color: Colors.white),
                          start: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[5],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(6);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          top: BorderSide(color: Colors.white),
                          end: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[6],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(7);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          top: BorderSide(color: Colors.white),
                          end: BorderSide(color: Colors.white),
                          start: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[7],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      gameProvider.makeMove(8);
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        border: BorderDirectional(
                          top: BorderSide(color: Colors.white),
                          start: BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          gameProvider.game.board.boardState[8],
                          style: TextStyle(color: Colors.white, fontSize: 48),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildModernButton(
                onPressed: () => gameProvider.reset(),
                label: "Reset",
                icon: Icons.refresh,
                color: Colors.grey.shade900,
              ),
              const SizedBox(width: 20),
              _buildModernButton(
                onPressed: gameProvider.canUndo
                    ? () => gameProvider.undoLastMove()
                    : null,
                label: "Undo",
                icon: Icons.undo,
                color: Colors.grey.shade900,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModernButton({
    required VoidCallback? onPressed,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withOpacity(0.8),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 8,
        shadowColor: color.withOpacity(0.5),
      ),
    );
  }

  Widget _buildSettingRow({required String label, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          child,
        ],
      ),
    );
  }
}
