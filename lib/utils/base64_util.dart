import 'dart:typed_data';
import 'dart:convert';
import 'package:flutter/material.dart';

Uint8List decodeBase64Image(String base64String) {
  try {
    String cleaned = base64String.replaceAll(RegExp(r'\s+'), '');

    if (cleaned.startsWith("data:image")) {
      cleaned = cleaned.substring(cleaned.indexOf(",") + 1);
    }

    int remainder = cleaned.length % 4;
    if (remainder > 0) {
      cleaned += "=" * (4 - remainder);
    }

    final bytes = base64Decode(cleaned);

    if (bytes.isEmpty) {
      debugPrint("❌ Base64 decoded but result is empty.");
    } else {
      debugPrint("✅ Base64 decoded successfully, length: ${bytes.length}");
    }

    return bytes;
  } catch (e) {
    debugPrint("❌ Base64 decode error: $e");
    return Uint8List(0);
  }
}
