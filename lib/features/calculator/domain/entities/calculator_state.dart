class CalculatorState {
  final String display;
  final String expression;
  final bool justCalculated;
  final bool waitingForOperand;

  const CalculatorState({
    required this.display,
    required this.expression,
    required this.justCalculated,
    required this.waitingForOperand,
  });

  factory CalculatorState.initial() {
    return const CalculatorState(
      display: '0',
      expression: '',
      justCalculated: false,
      waitingForOperand: false,
    );
  }

  CalculatorState copyWith({
    String? display,
    String? expression,
    bool? justCalculated,
    bool? waitingForOperand,
  }) {
    return CalculatorState(
      display: display ?? this.display,
      expression: expression ?? this.expression,
      justCalculated: justCalculated ?? this.justCalculated,
      waitingForOperand: waitingForOperand ?? this.waitingForOperand,
    );
  }

  String get fullExpression {
    return expression.isEmpty ? display : '$expression$display';
  }
}
