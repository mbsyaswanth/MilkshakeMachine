import 'package:flutter/material.dart';

class AmericanCaptainButton extends StatelessWidget {
  const AmericanCaptainButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onPressed,
    style: TextButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 236, 60, 60),
      foregroundColor: Colors.white,
      minimumSize: const Size(150, 30), // width: 150, height: 40
    ),
    child: Text(
      text,
      style: TextStyle(
        fontFamily: "AmericanCaptain",
        fontSize: 20,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    ),
  );
}
