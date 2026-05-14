import '../entities/calculator_state.dart';

class CalculateButtonUseCase {
  const CalculateButtonUseCase();

  CalculatorState execute(CalculatorState state, String label) {
    if (label == 'C') {
      return CalculatorState.initial();
    }

    if (label == '⌫') {
      final display = state.display.length > 1
          ? state.display.substring(0, state.display.length - 1)
          : '0';
      return state.copyWith(display: display);
    }

    if (label == '+/-') {
      if (state.display == '0') return state;
      final display = state.display.startsWith('-')
          ? state.display.substring(1)
          : '-${state.display}';
      return state.copyWith(display: display);
    }

    if (label == '%') {
      final value = double.tryParse(state.display) ?? 0;
      return state.copyWith(display: _formatResult(value / 100));
    }

    if ('+-×÷'.contains(label)) {
      final firstOperand = double.tryParse(state.display) ?? 0;
      final expression = '${_formatResult(firstOperand)} $label';
      return state.copyWith(
        firstOperand: firstOperand,
        operator: label,
        expression: expression,
        waitingForSecond: true,
        justEvaluated: false,
      );
    }

    if (label == '=') {
      if (state.operator.isEmpty) return state;
      final secondOperand = double.tryParse(state.display) ?? 0;
      final expression =
          '${state.expression} ${_formatResult(secondOperand)} =';
      final result =
          _calculateResult(state.firstOperand, secondOperand, state.operator);
      return state.copyWith(
        display: _formatResult(result),
        expression: expression,
        operator: '',
        waitingForSecond: false,
        justEvaluated: true,
      );
    }

    if (label == '.') {
      if (state.waitingForSecond || state.justEvaluated) {
        return state.copyWith(
          display: '0.',
          waitingForSecond: false,
          justEvaluated: false,
        );
      }

      if (!state.display.contains('.')) {
        return state.copyWith(display: '${state.display}.');
      }

      return state;
    }

    // Digit button
    if (state.waitingForSecond || state.justEvaluated) {
      return state.copyWith(
        display: label,
        waitingForSecond: false,
        justEvaluated: false,
      );
    }

    final display = state.display == '0' ? label : state.display + label;
    return state.copyWith(display: display);
  }

  double _calculateResult(double first, double second, String operator) {
    switch (operator) {
      case '+':
        return first + second;
      case '-':
        return first - second;
      case '×':
        return first * second;
      case '÷':
        return second != 0 ? first / second : 0;
      default:
        return second;
    }
  }

  String _formatResult(double value) {
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    var result = value.toStringAsFixed(8);
    result = result.replaceAll(RegExp(r'0+$'), '');
    result = result.replaceAll(RegExp(r'\.$'), '');
    return result;
  }
}
