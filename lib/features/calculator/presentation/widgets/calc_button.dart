import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:calculator_app/core/theme/app_colors.dart';

class CalcButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const CalcButton({required this.label, required this.onTap, super.key});

  @override
  State<CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<CalcButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  bool get _isOperator => '÷×-+'.contains(widget.label);
  bool get _isEquals => widget.label == '=';
  bool get _isSpecial =>
      widget.label == 'AC' || widget.label == '+/-' || widget.label == '%';
  bool get _isDelete => widget.label == '⌫';

  Color get _background {
    if (_isEquals) return AppColors.eqBtn;
    if (_isOperator) return AppColors.opBtn;
    if (_isDelete) return AppColors.danger;
    if (_isSpecial) return AppColors.card;
    return AppColors.numBtn;
  }

  Color get _foreground {
    if (_isEquals) return AppColors.bg;
    if (_isOperator) return AppColors.goldLight;
    if (_isDelete) return Colors.redAccent.shade100;
    if (_isSpecial) return AppColors.goldLight;
    return AppColors.white;
  }

  Gradient? get _gradient {
    if (_isEquals) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.goldLight, AppColors.gold, AppColors.goldDark],
      );
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      lowerBound: 0,
      upperBound: 1,
    );
    _scale = Tween<double>(begin: 1, end: .88).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        HapticFeedback.lightImpact();
        _controller.forward();
        widget.onTap();
      },
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          decoration: BoxDecoration(
            gradient: _gradient,
            color: _gradient == null ? _background : null,
            borderRadius: BorderRadius.circular(18),
            border: _isOperator || _isEquals
                ? Border.all(color: AppColors.gold.withOpacity(.25))
                : null,
            boxShadow: _isEquals
                ? [
                    BoxShadow(
                      color: AppColors.gold.withOpacity(.35),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: widget.label == '⌫'
                ? Icon(Icons.backspace_outlined, color: _foreground, size: 22)
                : Text(
                    widget.label,
                    style: TextStyle(
                      color: _foreground,
                      fontSize: _isOperator || _isEquals ? 26 : 22,
                      fontWeight: _isEquals ? FontWeight.w700 : FontWeight.w400,
                      height: 1,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
