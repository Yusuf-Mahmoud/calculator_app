import 'package:flutter/material.dart';

class CalcButton extends StatelessWidget {
  final String label;
  final void Function(String) onTap;

  const CalcButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isOperator = '÷×+-='.contains(label);
    final buttonColor =
        isOperator ? const Color(0xFFFF9F0A) : const Color(0xFF2C2C2E);

    return GestureDetector(
      onTap: () => onTap(label),
      child: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
