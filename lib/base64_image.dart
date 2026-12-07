import 'dart:typed_data';
import 'dart:convert';
import 'package:flutter/material.dart';

/// A widget that renders a base64 image (data URI or raw base64).
/// Falls back to a placeholder when the data is invalid.
class Base64Image extends StatelessWidget {
  final String? base64;
  final double? width;
  final double? height;
  final Widget? placeholder;
  final Widget? errorWidget;

  const Base64Image({
    super.key,
    required this.base64,
    this.width,
    this.height,
    this.placeholder,
    this.errorWidget,
  });

  static Uint8List? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    String value = raw.trim();
    if (value.contains(',')) {
      value = value.substring(value.indexOf(',') + 1);
    }
    try {
      return base64Decode(value);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bytes = decode(base64);
    if (bytes == null) {
      return errorWidget ??
          Container(
            width: width,
            height: height,
            color: Colors.grey[300],
            child: const Icon(Icons.image_not_supported, color: Colors.grey),
          );
    }
    return Image.memory(
      bytes,
      width: width,
      height: height,
      fit:.cover,
      gaplessPlayback: true,
    );
  }
}