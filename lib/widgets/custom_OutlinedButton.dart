// ignore_for_file: file_names, camel_case_types

import 'package:flutter/material.dart';
import 'package:movies_app/common/theme/app_color.dart';

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton({
    super.key,
    this.onPressed,
    required this.child,
    this.color,
    this.side,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final Color? color;

  final BorderSide? side;

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 48,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColor.botomNB,
            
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
    )]);
  }
}