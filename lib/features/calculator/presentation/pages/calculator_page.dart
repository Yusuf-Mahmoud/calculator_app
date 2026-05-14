import 'package:flutter/material.dart';

import '../controllers/calculator_controller.dart';
import '../widgets/calc_button.dart';
import '../../domain/usecases/calculate_button_usecase.dart';
import '../../domain/entities/calculator_state.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  late final CalculatorController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CalculatorController(const CalculateButtonUseCase());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final state = _controller.state;
        return Scaffold(
          backgroundColor: const Color(0xFF1C1C1E),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  flex: 3,
                  child: _buildDisplayArea(state),
                ),
                Container(
                  height: 0.5,
                  color: const Color(0xFF3A3A3C),
                ),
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
      },
    );
  }

  Widget _buildDisplayArea(CalculatorState state) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      alignment: Alignment.bottomRight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            state.expression,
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
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              state.display,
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
    );
  }

  Widget _buildRow(List<String> labels) {
    return Expanded(
      child: Row(
        children: labels
            .asMap()
            .entries
            .map((entry) {
              final index = entry.key;
              final label = entry.value;
              return [
                Expanded(
                    child: CalcButton(
                        label: label, onTap: _controller.onButtonTap)),
                if (index < labels.length - 1) const SizedBox(width: 12),
              ];
            })
            .expand((widget) => widget)
            .toList(),
      ),
    );
  }

  Widget _buildLastRow() {
    return Expanded(
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: CalcButton(label: '0', onTap: _controller.onButtonTap),
          ),
          const SizedBox(width: 12),
          Expanded(
              child: CalcButton(label: '.', onTap: _controller.onButtonTap)),
          const SizedBox(width: 12),
          Expanded(
              child: CalcButton(label: '=', onTap: _controller.onButtonTap)),
        ],
      ),
    );
  }
}
