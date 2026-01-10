import 'package:drift/drift.dart';

import '../database/database.dart';
import '../models/clipboard_item.dart';

class StorageService {
  StorageService();

  final AppDatabase _db = AppDatabase();

  Future<void> saveHistory(List<ClipboardItem> items) async {
    final companions = items.map((item) {
      return ClipboardItemsCompanion(
        id: Value(item.id),
        content: Value(item.content),
        timestamp: Value(item.timestamp),
        type: Value(item.type.index),
        imageData: Value(item.imageData),
      );
    }).toList();

    await _db.replaceAllItems(companions);
  }

  Future<List<ClipboardItem>> getHistory() async {
    final items = await _db.getAllItems();

    // Sort items by timestamp descending to match previous behavior
    final sortedItems = List<ClipboardEntry>.from(items)
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return sortedItems.map((item) {
      return ClipboardItem(
        id: item.id,
        content: item.content,
        timestamp: item.timestamp,
        type: ClipboardItemType.values[item.type],
        imageData: item.imageData,
      );
    }).toList();
  }
}
