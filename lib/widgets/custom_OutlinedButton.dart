// ignore_for_file: file_names, camel_case_types

import 'package:flutter/material.dart';

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton({
    super.key,
    this.onPressed,
    required this.child,
    this.color,
    this.side, this.colorside,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final Color? color;
final Color? colorside;  
  final BorderSide? side;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: color,
          side:
              side ??
              BorderSide(
                width: 1.5,
                color: colorside ?? Colors.black,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
        ),
        onPressed: onPressed,
        child: child,
      ),
    );
  }
}