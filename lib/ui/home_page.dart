import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/clipboard_item.dart';
import '../services/clipboard_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _copyToClipboard(
    BuildContext context,
    ClipboardItem item,
  ) async {
    final clipboardService = context.read<ClipboardService>();
    await clipboardService.copyToClipboard(item);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            item.type == ClipboardItemType.image
                ? 'Image copied to clipboard!'
                : item.type == ClipboardItemType.file
                ? 'File paths copied to clipboard!'
                : 'Text copied to clipboard!',
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final clipboardService = context.watch<ClipboardService>();
    final items = clipboardService.history;

    return Scaffold(
      backgroundColor: Colors.black, // Fallback
      appBar: AppBar(
        title: const Text('Clipboard History'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.black.withOpacity(0.5)),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep, color: Colors.redAccent),
            onPressed: () {
              clipboardService.clearHistory();
            },
            tooltip: 'Clear History',
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)],
          ),
        ),
        child: items.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.copy_all,
                      size: 64,
                      color: Colors.white.withOpacity(0.2),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No history yet',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  16,
                  16,
                  24,
                ), // Top padding for AppBar
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ClipboardItemCard(
                    item: item,
                    onTap: () => _copyToClipboard(context, item),
                  );
                },
              ),
      ),
    );
  }
}

class ClipboardItemCard extends StatelessWidget {
  final ClipboardItem item;
  final Function() onTap;
  const ClipboardItemCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => onTap(),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getTypeColor(item.type).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            DateFormat('HH:mm:ss').format(item.timestamp),
                            style: TextStyle(
                              color: _getTypeColor(item.type),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          _getTypeIcon(item.type),
                          size: 16,
                          color: _getTypeColor(item.type).withOpacity(0.7),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.copy,
                      size: 16,
                      color: Colors.white.withOpacity(0.3),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (item.type == ClipboardItemType.image &&
                    item.imageData != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.memory(
                      item.imageData!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Text(
                            'Error loading image',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        );
                      },
                    ),
                  )
                else
                  Text(
                    item.content,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getTypeColor(ClipboardItemType type) {
    switch (type) {
      case ClipboardItemType.text:
        return Colors.blueAccent;
      case ClipboardItemType.image:
        return Colors.purpleAccent;
      case ClipboardItemType.file:
        return Colors.orangeAccent;
    }
  }

  IconData _getTypeIcon(ClipboardItemType type) {
    switch (type) {
      case ClipboardItemType.text:
        return Icons.text_fields;
      case ClipboardItemType.image:
        return Icons.image;
      case ClipboardItemType.file:
        return Icons.file_present;
    }
  }
}
