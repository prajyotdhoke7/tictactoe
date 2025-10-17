import 'package:flutter/material.dart';
import 'cell.dart';

class Board extends StatelessWidget {
  final List<String> board;
  final List<int> winningIndices;
  final void Function(int) onCellTapped;
  final AnimationController? highlightAnimation;

  const Board({
    super.key,
    required this.board,
    required this.onCellTapped,
    required this.winningIndices,
    this.highlightAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 9,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        final symbol = board[index];
        final isWinningCell = winningIndices.contains(index);

        return GestureDetector(
          onTap: () {
            onCellTapped(index);
          },
          child: isWinningCell && highlightAnimation != null
              ? AnimatedBuilder(
                  animation: highlightAnimation!,
                  builder: (context, child) {
                    return Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.yellow.withOpacity(
                                0.6 + 0.4 * highlightAnimation!.value),
                            blurRadius: 10 + 10 * highlightAnimation!.value,
                            spreadRadius: 1 + 5 * highlightAnimation!.value,
                          ),
                        ],
                      ),
                      child: child,
                    );
                  },
                  child: Cell(
                    symbol: symbol,
                    highlight: true,
                  ),
                )
              : Cell(
                  symbol: symbol,
                  highlight: isWinningCell,
                ),
        );
      },
    );
  }
}
