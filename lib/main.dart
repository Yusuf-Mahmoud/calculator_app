import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _expression = '';
  double _firstOperand = 0;
  String _operator = '';
  bool _waitingForSecond = false;
  bool _justEvaluated = false;

  void _onButton(String label) {
    setState(() {
      if (label == 'C') {
        _display = '0';
        _expression = '';
        _firstOperand = 0;
        _operator = '';
        _waitingForSecond = false;
        _justEvaluated = false;
        return;
      }

      if (label == '⌫') {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = '0';
        }
        return;
      }

      if (label == '+/-') {
        if (_display != '0') {
          if (_display.startsWith('-')) {
            _display = _display.substring(1);
          } else {
            _display = '-$_display';
          }
        }
        return;
      }

      if (label == '%') {
        final val = double.tryParse(_display) ?? 0;
        _display = _formatResult(val / 100);
        return;
      }

      if ('+-×÷'.contains(label)) {
        _firstOperand = double.tryParse(_display) ?? 0;
        _operator = label;
        _expression = '${_formatResult(_firstOperand)} $label';
        _waitingForSecond = true;
        _justEvaluated = false;
        return;
      }

      if (label == '=') {
        if (_operator.isEmpty) return;
        final second = double.tryParse(_display) ?? 0;
        _expression = '$_expression ${_formatResult(second)} =';
        double result = 0;
        switch (_operator) {
          case '+':
            result = _firstOperand + second;
          case '-':
            result = _firstOperand - second;
          case '×':
            result = _firstOperand * second;
          case '÷':
            result = second != 0 ? _firstOperand / second : 0;
        }
        _display = _formatResult(result);
        _operator = '';
        _waitingForSecond = false;
        _justEvaluated = true;
        return;
      }

      if (label == '.') {
        if (_waitingForSecond || _justEvaluated) {
          _display = '0.';
          _waitingForSecond = false;
          _justEvaluated = false;
          return;
        }
        if (!_display.contains('.')) _display += '.';
        return;
      }

      // digit
      if (_waitingForSecond || _justEvaluated) {
        _display = label;
        _waitingForSecond = false;
        _justEvaluated = false;
      } else {
        _display = _display == '0' ? label : _display + label;
      }
    });
  }

  String _formatResult(double val) {
    if (val == val.truncateToDouble()) {
      return val.toInt().toString();
    }
    String s = val.toStringAsFixed(8);
    s = s.replaceAll(RegExp(r'0+$'), '');
    s = s.replaceAll(RegExp(r'\.$'), '');
    return s;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(
        child: Column(
          children: [
            // Display
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Expression line
                    Text(
                      _expression,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textDirection: TextDirection.ltr,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Color(0xFF8E8E93),
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Main display
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        _display,
                        textDirection: TextDirection.ltr,
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.w200,
                          color: Colors.white,
                          letterSpacing: -2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Divider
            Container(
              height: 0.5,
              color: const Color(0xFF3A3A3C),
            ),

            // Buttons
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildRow(['C', '+/-', '%', '÷']),
                    const SizedBox(height: 12),
                    _buildRow(['7', '8', '9', '×']),
                    const SizedBox(height: 12),
                    _buildRow(['4', '5', '6', '-']),
                    const SizedBox(height: 12),
                    _buildRow(['1', '2', '3', '+']),
                    const SizedBox(height: 12),
                    _buildLastRow(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(List<String> labels) {
    return Expanded(
      child: Row(
        children: labels.asMap().entries.map((e) {
          final i = e.key;
          final label = e.value;
          return [
            Expanded(child: _CalcButton(label: label, onTap: _onButton)),
            if (i < labels.length - 1) const SizedBox(width: 12),
          ];
        }).expand((x) => x).toList(),
      ),
    );
  }

  Widget _buildLastRow() {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: _CalcButton(label: '0', onTap: _onButton, wide: true),
          ),
          const SizedBox(width: 12),
          Expanded(child: _CalcButton(label: '.', onTap: _onButton)),
          const SizedBox(width: 12),
          Expanded(child: _CalcButton(label: '=', onTap: _onButton)),
        ],
      ),
    );
  }
}

class _CalcButton extends StatefulWidget {
  final String label;
  final void Function(String) onTap;
  final bool wide;

  const _CalcButton({
    required this.label,
    required this.onTap,
    this.wide = false,
  });

  @override
  State<_CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<_CalcButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
    );
    _scale = Tween(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Color get _bgColor {
    if (widget.label == '=') return const Color(0xFF1D9E75);
    if ('÷×-+'.contains(widget.label)) return const Color(0xFF2C2C2E).withOpacity(1);
    if ('C+/-%⌫'.contains(widget.label) || widget.label == 'C') {
      return const Color(0xFF3A3A3C);
    }
    return const Color(0xFF2C2C2E);
  }

  Color get _textColor {
    if (widget.label == '=') return Colors.white;
    if ('÷×-+'.contains(widget.label)) return const Color(0xFF1D9E75);
    if (widget.label == 'C') return const Color(0xFFFF6B6B);
    return Colors.white;
  }

  double get _fontSize {
    if ('÷×'.contains(widget.label)) return 26;
    if (widget.label == '=') return 28;
    return 22;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap(widget.label);
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          decoration: BoxDecoration(
            color: _bgColor,
            borderRadius: BorderRadius.circular(widget.wide ? 36 : 18),
            border: Border.all(
              color: const Color(0xFF3A3A3C),
              width: 0.5,
            ),
          ),
          alignment: widget.wide
              ? Alignment.centerLeft
              : Alignment.center,
          padding: widget.wide
              ? const EdgeInsets.only(left: 28)
              : EdgeInsets.zero,
          child: Text(
            widget.label,
            style: TextStyle(
              fontSize: _fontSize,
              fontWeight: FontWeight.w400,
              color: _textColor,
            ),
          ),
        ),
      ),
    );
  }
}
