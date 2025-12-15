import 'package:flutter/material.dart';

class PasswordStrengthBar extends StatelessWidget {
  const PasswordStrengthBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _bar(active: true),
        const SizedBox(width: 6),
        _bar(active: true),
        const SizedBox(width: 6),
        _bar(active: true),
        const SizedBox(width: 6),
        _bar(active: false),
        const SizedBox(width: 12),
        const Text(
          "Strong",
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _bar({required bool active}) {
    return Expanded(
      child: Container(
        height: 4,
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}
