class CalculationException implements Exception {
  final String message;
  const CalculationException([this.message = 'Calculation error']);

  @override
  String toString() => 'CalculationException: $message';
}

class CalculateExpressionUseCase {
  String execute(String expression) {
    final normalized = expression.replaceAll('×', '*').replaceAll('÷', '/');
    final result = _CalculatorEngine.evaluate(normalized);
    return _CalculatorEngine.format(result);
  }
}

class _CalculatorEngine {
  static double evaluate(String expression) {
    final tokens = _tokenize(expression);
    return _parseExpression(tokens, _Cursor());
  }

  static List<String> _tokenize(String input) {
    final tokens = <String>[];
    int index = 0;
    while (index < input.length) {
      final char = input[index];
      if (char == ' ') {
        index++;
        continue;
      }
      if (char == '-' && (tokens.isEmpty || _isOperator(tokens.last))) {
        int end = index + 1;
        while (
            end < input.length && (_isDigit(input[end]) || input[end] == '.')) {
          end++;
        }
        tokens.add(input.substring(index, end));
        index = end;
      } else if (_isDigit(char) || char == '.') {
        int end = index;
        while (
            end < input.length && (_isDigit(input[end]) || input[end] == '.')) {
          end++;
        }
        tokens.add(input.substring(index, end));
        index = end;
      } else if ('+-*/'.contains(char)) {
        tokens.add(char);
        index++;
      } else {
        index++;
      }
    }
    return tokens;
  }

  static bool _isDigit(String char) =>
      char.codeUnitAt(0) >= 48 && char.codeUnitAt(0) <= 57;
  static bool _isOperator(String token) =>
      token == '+' || token == '-' || token == '*' || token == '/';

  static double _parseExpression(List<String> tokens, _Cursor cursor) {
    var value = _parseTerm(tokens, cursor);
    while (cursor.pos < tokens.length &&
        (tokens[cursor.pos] == '+' || tokens[cursor.pos] == '-')) {
      final op = tokens[cursor.pos++];
      final right = _parseTerm(tokens, cursor);
      value = op == '+' ? value + right : value - right;
    }
    return value;
  }

  static double _parseTerm(List<String> tokens, _Cursor cursor) {
    var value = _parseFactor(tokens, cursor);
    while (cursor.pos < tokens.length &&
        (tokens[cursor.pos] == '*' || tokens[cursor.pos] == '/')) {
      final op = tokens[cursor.pos++];
      final right = _parseFactor(tokens, cursor);
      if (op == '/') {
        if (right == 0) {
          throw const CalculationException('Division by zero');
        }
        value /= right;
      } else {
        value *= right;
      }
    }
    return value;
  }

  static double _parseFactor(List<String> tokens, _Cursor cursor) {
    if (cursor.pos >= tokens.length) {
      throw const CalculationException('Unexpected end of expression');
    }
    return double.parse(tokens[cursor.pos++]);
  }

  static String format(double value) {
    if (value == value.truncateToDouble() && value.abs() < 1e15) {
      return value.toInt().toString();
    }
    final formatted = value.toStringAsPrecision(10);
    if (formatted.contains('.')) {
      return formatted
          .replaceAll(RegExp(r'0+$'), '')
          .replaceAll(RegExp(r'\.$'), '');
    }
    return formatted;
  }
}

class _Cursor {
  int pos = 0;
}
