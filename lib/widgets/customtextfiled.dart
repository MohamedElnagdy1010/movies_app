// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movies_app/common/theme/app_color.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.titleText,
    this.prefixIconPath,
    this.isPassword = false,
    this.maxLines = 1,
    this.controller,
    this.validator,
  });

  final String hintText;
  final String? titleText;
  final String? prefixIconPath;
  final bool isPassword;
  final int? maxLines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isSvg(String path) => path.contains(".svg");
  late bool isObscured = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        if (widget.titleText != null)
          Text(widget.titleText ?? '', style: theme.textTheme.titleMedium),

        TextFormField(
          style: theme.textTheme.labelMedium!.copyWith(color: Colors.white),
          controller: widget.controller,
          obscureText: isObscured,
          enableSuggestions: !widget.isPassword,
          autocorrect: !widget.isPassword,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: widget.validator,
          maxLines: widget.maxLines,
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          decoration: InputDecoration(
            hintText: widget.hintText,
            filled: true,
            fillColor: AppColor.textFieldColor,

            prefixIcon: widget.prefixIconPath == null
                ? null
                : Padding(
                    padding: const EdgeInsets.only(
                      left: 16,
                      top: 12,
                      bottom: 12,
                      right: 8,
                    ),
                    child: _isSvg(widget.prefixIconPath!)
                        ? SvgPicture.asset(
                            widget.prefixIconPath!,
                            colorFilter: const ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          )
                        : Image.asset(
                            widget.prefixIconPath!,
                            color: Colors.white,
                          ),
                  ),

            hintStyle: theme.textTheme.labelSmall!.copyWith(
              color: Colors.white.withAlpha(153),
            ),

            border: _generateBorderStyle(theme),
            enabledBorder: _generateBorderStyle(theme),
            focusedBorder: _generateBorderStyle(
              theme,
              color: AppColor.btncolor,
            ),
          ),
        ),
      ],
    );
  }

  _generateBorderStyle(ThemeData theme, {Color? color}) => OutlineInputBorder(
    borderSide: BorderSide(color: color ?? theme.dividerColor),
    borderRadius: BorderRadius.circular(16),
  );
}
