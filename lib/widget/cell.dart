import 'package:flutter/material.dart';

class Cell extends StatelessWidget {
  final String symbol;
  final bool highlight;

  const Cell({
    super.key,
    required this.symbol,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = symbol == 'X' ? Colors.blue : Colors.red;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      decoration: BoxDecoration(
        color: highlight ? Colors.yellow.shade300 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
        boxShadow: highlight
            ? [
                BoxShadow(
                  color: Colors.yellow.shade600,
                  blurRadius: 12,
                  spreadRadius: 3,
                ),
              ]
            : null,
      ),
      child: Center(
        child: Text(
          symbol,
          style: TextStyle(
            fontSize: 64,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}
