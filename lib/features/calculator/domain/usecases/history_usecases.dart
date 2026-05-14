import '../entities/history_item.dart';
import '../repositories/history_repository.dart';

class FetchCalculationHistoryUseCase {
  final HistoryRepository repository;

  FetchCalculationHistoryUseCase(this.repository);

  Future<List<HistoryItem>> execute() {
    return repository.fetchHistory();
  }
}

class SaveCalculationHistoryUseCase {
  final HistoryRepository repository;

  SaveCalculationHistoryUseCase(this.repository);

  Future<void> execute(String expression, String result) {
    return repository.saveCalculation(
      HistoryItem(
        expression: expression,
        result: result,
        createdAt: DateTime.now(),
      ),
    );
  }
}

class ClearHistoryUseCase {
  final HistoryRepository repository;

  ClearHistoryUseCase(this.repository);

  Future<void> execute() {
    return repository.clearHistory();
  }
}

class DeleteHistoryItemUseCase {
  final HistoryRepository repository;

  DeleteHistoryItemUseCase(this.repository);

  Future<void> execute(int id) {
    return repository.deleteHistoryItem(id);
  }
}
