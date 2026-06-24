// lib/widgets/language_toggle.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/common/theme/app_color.dart';

class LanguageToggle extends StatefulWidget {
  final void Function(String langCode)? onChanged;
  const LanguageToggle({super.key, this.onChanged});

  @override
  State<LanguageToggle> createState() => _LanguageToggleState();
}

class _LanguageToggleState extends State<LanguageToggle> {
  int _current = 0; // 0 = EN, 1 = AR

  final List<Map<String, String>> _langs = [
    {'code': 'en', 'asset': 'usa'},
    {'code': 'ar', 'asset': 'egypt'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColor.botomNB,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Theme.of(context).hoverColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(_langs.length, (index) {
          final isSelected = index == _current;
          final asset = index == 0
              ? Assets.icons.usa.path
              : Assets.icons.egypt.path;
          return GestureDetector(
            onTap: () {
              setState(() => _current = index);
              widget.onChanged?.call(_langs[index]['code']!);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 2),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).hoverColor.withOpacity(0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(50),
              ),
              child: SvgPicture.asset(asset, width: 24, height: 24),
            ),
          );
        }),
      ),
    );
  }
}
