import 'package:flutter/material.dart';


class RememberMeButton extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onForgotTap;

  const RememberMeButton({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onForgotTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
    // ========= Remember Me========
    Row(
    children: [
    Checkbox(
    value: value,
      checkColor: Colors.white,
      onChanged: onChanged,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    ),
    const Text(
    "Remember Me",
    style: TextStyle(fontSize: 14),
    ),
    ],
    ),
    SizedBox(width: 5,),
    GestureDetector(
    onTap: onForgotTap,
    child: Padding(
    padding: const EdgeInsets.only(right: 24),
    child: const Text(
    "Forgot Password",
    style: TextStyle(
    color: Colors.blueAccent,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    ),
    ),

    ),
    ),
    ],
    );
    }
}