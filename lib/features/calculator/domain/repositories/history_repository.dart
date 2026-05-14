import '../entities/history_item.dart';

abstract class HistoryRepository {
  Future<void> saveCalculation(HistoryItem item);
  Future<List<HistoryItem>> fetchHistory();
  Future<void> clearHistory();
  Future<void> deleteHistoryItem(int id);
}
