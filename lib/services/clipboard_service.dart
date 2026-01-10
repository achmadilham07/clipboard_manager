import 'package:clipboard_watcher/clipboard_watcher.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:pasteboard/pasteboard.dart';
import 'package:uuid/uuid.dart';

import '../models/clipboard_item.dart';
import 'notification_service.dart';
import 'storage_service.dart';

class ClipboardService extends ChangeNotifier with ClipboardListener {
  final StorageService _storageService;
  final NotificationService _notificationService;
  final Uuid _uuid = const Uuid();

  ClipboardService({
    required StorageService storageService,
    required NotificationService notificationService,
  }) : _storageService = storageService,
       _notificationService = notificationService;

  List<ClipboardItem> _history = [];
  List<ClipboardItem> get history => List.unmodifiable(_history);

  String? _lastInternalCopy;

  Future<void> init() async {
    clipboardWatcher.addListener(this);
    await clipboardWatcher.start();
    _history = await _storageService.getHistory();
    notifyListeners();
  }

  Future<void> copyToClipboard(ClipboardItem item) async {
    _lastInternalCopy = item.content;

    if (item.type == ClipboardItemType.image && item.imageData != null) {
      await Pasteboard.writeImage(item.imageData!);
    } else if (item.type == ClipboardItemType.file) {
      final paths = item.content.split('\n');
      await Pasteboard.writeFiles(paths);
    } else {
      await Clipboard.setData(ClipboardData(text: item.content));
    }

    // Reset after a short delay just in case onClipboardChanged doesn't fire
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_lastInternalCopy == item.content) {
        _lastInternalCopy = null;
      }
    });
  }

  @override
  void onClipboardChanged() async {
    // 1. Check for Files
    try {
      final files = await Pasteboard.files();
      if (files.isNotEmpty) {
        final filesString = files.join('\n');
        if (filesString == _lastInternalCopy) return;
        await _addClipboardItem(filesString, type: ClipboardItemType.file);
        return;
      }
    } catch (e) {
      debugPrint('Error reading files from clipboard: $e');
    }

    // 2. Check for Image
    try {
      final imageBytes = await Pasteboard.image;
      if (imageBytes != null) {
        // We can't easily compare image bytes for _lastInternalCopy if it was text
        // But we can check if it's the same as the last item in history if it was an image
        if (_history.isNotEmpty &&
            _history.first.type == ClipboardItemType.image &&
            _history.first.imageData?.length == imageBytes.length) {
          // Simple length check as a heuristic, or full byte comparison
          return;
        }

        await _addClipboardItem(
          'Image',
          type: ClipboardItemType.image,
          imageData: imageBytes,
        );
        return;
      }
    } catch (e) {
      debugPrint('Error reading image from clipboard: $e');
    }

    // 3. Fallback to Text
    ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;

    if (text != null && text.isNotEmpty) {
      if (text == _lastInternalCopy) {
        return;
      }
      _addClipboardItem(text, type: ClipboardItemType.text);
    }
  }

  Future<void> _addClipboardItem(
    String text, {
    ClipboardItemType type = ClipboardItemType.text,
    Uint8List? imageData,
  }) async {
    // Avoid duplicates at the top
    if (_history.isNotEmpty &&
        _history.first.content == text &&
        _history.first.type == type) {
      // For images, we already checked length above, but this handles text/files
      return;
    }

    final newItem = ClipboardItem(
      id: _uuid.v4(),
      content: text,
      timestamp: DateTime.now(),
      type: type,
      imageData: imageData,
    );

    _history.insert(0, newItem);

    // Keep only 10 items
    if (_history.length > 10) {
      _history = _history.sublist(0, 10);
    }

    await _storageService.saveHistory(_history);
    notifyListeners();

    _notificationService.showNotification(
      title: type == ClipboardItemType.file
          ? 'File Copied'
          : type == ClipboardItemType.image
          ? 'Image Copied'
          : 'Copied to Clipboard',
      body: type == ClipboardItemType.image ? 'Image data stored' : text,
    );
  }

  Future<void> clearHistory() async {
    _history.clear();
    await _storageService.saveHistory(_history);
    notifyListeners();
  }

  // Allow manual adding (e.g. at startup check if needed, or manual copy)
  // Usually not needed if watcher is robust.
}
