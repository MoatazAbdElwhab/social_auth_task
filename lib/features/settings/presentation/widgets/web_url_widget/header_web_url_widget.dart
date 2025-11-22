import 'package:flutter/material.dart';

class HeaderWebUrlWidget extends StatelessWidget {
  const HeaderWebUrlWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.language, color: Colors.blue, size: 24),
        ),
        const SizedBox(width: 12),
        const Text(
          'Web URL',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
