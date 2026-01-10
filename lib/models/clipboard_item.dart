import 'dart:convert';
import 'dart:typed_data';

enum ClipboardItemType { text, image, file }

class ClipboardItem {
  final String id;
  final String
  content; // For text: the text itself. For files: joined paths. For images: empty or description.
  final DateTime timestamp;
  final ClipboardItemType type;
  final Uint8List? imageData;

  ClipboardItem({
    required this.id,
    required this.content,
    required this.timestamp,
    this.type = ClipboardItemType.text,
    this.imageData,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'type': type.index,
      'imageData': imageData != null ? base64Encode(imageData!) : null,
    };
  }

  factory ClipboardItem.fromMap(Map<String, dynamic> map) {
    return ClipboardItem(
      id: map['id'] ?? '',
      content: map['content'] ?? '',
      timestamp: DateTime.parse(map['timestamp']),
      type: ClipboardItemType.values[map['type'] ?? 0],
      imageData: map['imageData'] != null
          ? base64Decode(map['imageData'])
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ClipboardItem.fromJson(String source) =>
      ClipboardItem.fromMap(json.decode(source));
}
