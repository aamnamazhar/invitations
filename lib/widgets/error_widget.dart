import 'package:flutter/material.dart';

Widget buildErrorWidget(String message, VoidCallback onRetry) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline, size: 50, color: Colors.red),
        const SizedBox(height: 10),
        Text(
          "Something went wrong:\n$message",
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.red),
        ),
        const SizedBox(height: 10),
        ElevatedButton(onPressed: onRetry, child: const Text("Retry")),
      ],
    ),
  );
}
