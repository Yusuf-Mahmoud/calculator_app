class CalculatorState {
  final String display;
  final String expression;
  final double firstOperand;
  final String operator;
  final bool waitingForSecond;
  final bool justEvaluated;

  const CalculatorState({
    required this.display,
    required this.expression,
    required this.firstOperand,
    required this.operator,
    required this.waitingForSecond,
    required this.justEvaluated,
  });

  factory CalculatorState.initial() {
    return const CalculatorState(
      display: '0',
      expression: '',
      firstOperand: 0,
      operator: '',
      waitingForSecond: false,
      justEvaluated: false,
    );
  }

  CalculatorState copyWith({
    String? display,
    String? expression,
    double? firstOperand,
    String? operator,
    bool? waitingForSecond,
    bool? justEvaluated,
  }) {
    return CalculatorState(
      display: display ?? this.display,
      expression: expression ?? this.expression,
      firstOperand: firstOperand ?? this.firstOperand,
      operator: operator ?? this.operator,
      waitingForSecond: waitingForSecond ?? this.waitingForSecond,
      justEvaluated: justEvaluated ?? this.justEvaluated,
    );
  }
}
