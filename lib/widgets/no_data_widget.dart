import 'package:flutter/material.dart';

Widget buildNoDataWidget(String message) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.inbox, size: 50, color: Colors.grey),
        const SizedBox(height: 10),
        Text(message),
      ],
    ),
  );
}
