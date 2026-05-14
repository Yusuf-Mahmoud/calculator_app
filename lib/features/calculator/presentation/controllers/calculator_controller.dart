import 'package:flutter/foundation.dart';

import '../../domain/entities/calculator_state.dart';
import '../../domain/usecases/calculate_button_usecase.dart';

class CalculatorController extends ChangeNotifier {
  final CalculateButtonUseCase _useCase;
  CalculatorState _state = CalculatorState.initial();

  CalculatorController(this._useCase);

  CalculatorState get state => _state;

  void onButtonTap(String label) {
    _state = _useCase.execute(_state, label);
    notifyListeners();
  }
}
