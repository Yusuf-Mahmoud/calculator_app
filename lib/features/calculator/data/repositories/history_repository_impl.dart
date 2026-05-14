import '../../domain/entities/history_item.dart';
import '../../domain/repositories/history_repository.dart';
import '../datasources/history_local_data_source.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryLocalDataSource localDataSource;

  HistoryRepositoryImpl(this.localDataSource);

  @override
  Future<void> clearHistory() {
    return localDataSource.clearHistory();
  }

  @override
  Future<void> deleteHistoryItem(int id) {
    return localDataSource.deleteHistoryItem(id);
  }

  @override
  Future<List<HistoryItem>> fetchHistory() {
    return localDataSource.fetchHistory();
  }

  @override
  Future<void> saveCalculation(HistoryItem item) {
    return localDataSource.insertHistory(item);
  }
}
