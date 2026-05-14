import '../entities/calculator_state.dart';
import 'calculate_expression_usecase.dart';

class ProcessCalculatorInputUseCase {
  final CalculateExpressionUseCase calculateExpressionUseCase;

  const ProcessCalculatorInputUseCase(this.calculateExpressionUseCase);

  CalculatorState call(CalculatorState state, String key) {
    if (key == 'AC') return CalculatorState.initial();
    if (key == '⌫') return _backspace(state);
    if (key == '+/-') return _toggleSign(state);
    if (key == '%') return _percentage(state);
    if (_isOperator(key)) return _enterOperator(state, key);
    return _enterOperand(state, key);
  }

  bool _isOperator(String key) {
    return key == '+' || key == '-' || key == '×' || key == '÷';
  }

  CalculatorState _backspace(CalculatorState state) {
    if (state.justCalculated || state.display == 'Error') {
      return state.copyWith(display: '0', justCalculated: false);
    }

    if (state.display.length <= 1) {
      return state.copyWith(display: '0');
    }

    return state.copyWith(
        display: state.display.substring(0, state.display.length - 1));
  }

  CalculatorState _toggleSign(CalculatorState state) {
    if (state.display == '0' || state.display == 'Error') {
      return state;
    }

    final display = state.display.startsWith('-')
        ? state.display.substring(1)
        : '-${state.display}';

    return state.copyWith(display: display);
  }

  CalculatorState _percentage(CalculatorState state) {
    if (state.display == 'Error') return state;
    try {
      final value = double.parse(state.display) / 100;
      final formatted = calculateExpressionUseCase.execute(value.toString());
      return state.copyWith(display: formatted);
    } catch (_) {
      return state;
    }
  }

  CalculatorState _enterOperator(CalculatorState state, String key) {
    final currentDisplay = state.display == 'Error' ? '0' : state.display;
    final expression = state.justCalculated || state.waitingForOperand
        ? '$currentDisplay $key '
        : '${state.fullExpression} $key ';

    return state.copyWith(
      expression: expression,
      justCalculated: false,
      waitingForOperand: true,
    );
  }

  CalculatorState _enterOperand(CalculatorState state, String key) {
    if (state.justCalculated ||
        state.waitingForOperand ||
        state.display == 'Error') {
      return state.copyWith(
        display: key == '.' ? '0.' : key,
        justCalculated: false,
        waitingForOperand: false,
      );
    }

    if (key == '.' && state.display.contains('.')) {
      return state;
    }

    final display = state.display == '0' ? key : state.display + key;
    return state.copyWith(display: display);
  }
}
