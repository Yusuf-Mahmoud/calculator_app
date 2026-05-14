import 'package:flutter/foundation.dart';
import '../../domain/entities/calculator_state.dart';
import '../../domain/entities/history_item.dart';
import '../../domain/usecases/calculate_expression_usecase.dart';
import '../../domain/usecases/history_usecases.dart';
import '../../domain/usecases/process_input_usecase.dart';

class CalculatorController extends ChangeNotifier {
  final ProcessCalculatorInputUseCase processInputUseCase;
  final CalculateExpressionUseCase calculateExpressionUseCase;
  final SaveCalculationHistoryUseCase saveHistoryUseCase;
  final FetchCalculationHistoryUseCase fetchHistoryUseCase;
  final ClearHistoryUseCase clearHistoryUseCase;
  final DeleteHistoryItemUseCase deleteHistoryItemUseCase;

  CalculatorState _state = CalculatorState.initial();
  final List<HistoryItem> _history = [];
  bool _isHistoryLoading = false;

  CalculatorController({
    required this.processInputUseCase,
    required this.calculateExpressionUseCase,
    required this.saveHistoryUseCase,
    required this.fetchHistoryUseCase,
    required this.clearHistoryUseCase,
    required this.deleteHistoryItemUseCase,
  });

  CalculatorState get state => _state;
  List<HistoryItem> get history => List.unmodifiable(_history);
  bool get isHistoryLoading => _isHistoryLoading;

  void onKeyPressed(String key) async {
    if (key == '=') {
      await _calculate();
      return;
    }

    _state = processInputUseCase(_state, key);
    notifyListeners();
  }

  Future<void> _calculate() async {
    final expression = _state.fullExpression;
    if (!RegExp(r'[+\-×÷]').hasMatch(expression)) {
      return;
    }

    try {
      final result = calculateExpressionUseCase.execute(expression);
      await saveHistoryUseCase.execute(expression, result);
      _state = _state.copyWith(
        expression: '',
        display: result,
        justCalculated: true,
        waitingForOperand: false,
      );
    } catch (_) {
      _state = _state.copyWith(display: 'Error', justCalculated: true);
    }

    notifyListeners();
  }

  Future<void> loadHistory() async {
    _isHistoryLoading = true;
    notifyListeners();
    final items = await fetchHistoryUseCase.execute();
    _history
      ..clear()
      ..addAll(items);
    _isHistoryLoading = false;
    notifyListeners();
  }

  Future<void> clearHistory() async {
    await clearHistoryUseCase.execute();
    await loadHistory();
  }

  Future<void> deleteHistoryItem(int id) async {
    await deleteHistoryItemUseCase.execute(id);
    await loadHistory();
  }

  void pasteHistoryResult(String result) {
    _state = _state.copyWith(display: result, justCalculated: true);
    notifyListeners();
  }
}
