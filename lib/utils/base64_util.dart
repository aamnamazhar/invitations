import 'dart:typed_data';
import 'dart:convert';
import 'package:flutter/material.dart';

Uint8List decodeBase64Image(String base64String) {
  try {
    String cleaned = base64String.replaceAll(RegExp(r'\s+'), '');

    if (cleaned.contains(',')) {
      cleaned = cleaned.split(',').last;
    }

    int remainder = cleaned.length % 4;
    if (remainder > 0) {
      cleaned += '=' * (4 - remainder);
    }

    return base64Decode(cleaned);
  } catch (e) {
    debugPrint("Base64 decode error: $e");
    return Uint8List(0);
  }
}
