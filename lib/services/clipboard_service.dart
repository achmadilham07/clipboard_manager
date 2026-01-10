import 'package:clipboard_watcher/clipboard_watcher.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import '../models/clipboard_item.dart';
import 'notification_service.dart';
import 'storage_service.dart';

class ClipboardService with ClipboardListener {
  static final ClipboardService _instance = ClipboardService._internal();

  factory ClipboardService() {
    return _instance;
  }

  ClipboardService._internal();

  final StorageService _storageService = StorageService();
  final NotificationService _notificationService = NotificationService();
  final Uuid _uuid = const Uuid();

  List<ClipboardItem> _history = [];
  List<ClipboardItem> get history => List.unmodifiable(_history);

  final List<Function> _listeners = []; // Simple listener pattern

  void addListener(Function listener) {
    _listeners.add(listener);
  }

  void removeListener(Function listener) {
    _listeners.remove(listener);
  }

  void _notifyListeners() {
    for (var listener in _listeners) {
      listener();
    }
  }

  String? _lastInternalCopy;

  Future<void> init() async {
    clipboardWatcher.addListener(this);
    await clipboardWatcher.start();
    _history = await _storageService.getHistory();
    _notifyListeners();
  }

  Future<void> copyToClipboard(String text) async {
    _lastInternalCopy = text;
    await Clipboard.setData(ClipboardData(text: text));

    // Reset after a short delay just in case onClipboardChanged doesn't fire
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_lastInternalCopy == text) {
        _lastInternalCopy = null;
      }
    });
  }

  @override
  void onClipboardChanged() async {
    ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;

    if (text != null && text.isNotEmpty) {
      if (text == _lastInternalCopy) {
        return;
      }
      _addClipboardItem(text);
    }
  }

  Future<void> _addClipboardItem(String text) async {
    // Avoid duplicates at the top
    if (_history.isNotEmpty && _history.first.content == text) {
      return;
    }

    final newItem = ClipboardItem(
      id: _uuid.v4(),
      content: text,
      timestamp: DateTime.now(),
    );

    _history.insert(0, newItem);

    // Keep only 10 items
    if (_history.length > 10) {
      _history = _history.sublist(0, 10);
    }

    await _storageService.saveHistory(_history);
    _notifyListeners();

    _notificationService.showNotification(
      title: 'Copied to Clipboard',
      body: text,
    );
  }

  Future<void> clearHistory() async {
    _history.clear();
    await _storageService.saveHistory(_history);
    _notifyListeners();
  }

  // Allow manual adding (e.g. at startup check if needed, or manual copy)
  // Usually not needed if watcher is robust.
}
