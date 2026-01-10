
import 'dart:convert';

class ClipboardItem {
  final String id;
  final String content;
  final DateTime timestamp;

  ClipboardItem({
    required this.id,
    required this.content,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory ClipboardItem.fromMap(Map<String, dynamic> map) {
    return ClipboardItem(
      id: map['id'] ?? '',
      content: map['content'] ?? '',
      timestamp: DateTime.parse(map['timestamp']),
    );
  }

  String toJson() => json.encode(toMap());

  factory ClipboardItem.fromJson(String source) =>
      ClipboardItem.fromMap(json.decode(source));
}
