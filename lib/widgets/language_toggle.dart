// // lib/widgets/language_toggle.dart


// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// import 'package:movies_app/common/gen/assets.gen.dart';
// import 'package:movies_app/common/theme/app_color.dart';


// class LanguageToggle extends StatefulWidget {
//   final void Function(String langCode)? onChanged;
//   const LanguageToggle({super.key, this.onChanged});

//   @override
//   State<LanguageToggle> createState() => _LanguageToggleState();
// }

// class _LanguageToggleState extends State<LanguageToggle> {
//   int _current = 0; // 0 = EN, 1 = AR

//   final List<Map<String, String>> _langs = [
//     {'code': 'en', 'asset': 'usa'},
//     {'code': 'ar', 'asset': 'egypt'},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedToggleSwitch<int>.rolling(
//       current: _current,
//       values: const [0, 1],
//       onChanged: (val) {
//         setState(() => _current = val);
//         widget.onChanged?.call(_langs[val]['code']!);
//       },
//       iconBuilder: (value, size) {
//         final asset = value == 0
//             ? Assets.icons.usa.path
//             : Assets.icons.egypt.path;
//         return SvgPicture.asset(asset, width: size * 0.7, height: size * 0.7);
//       },
//       style: ToggleStyle(
//         backgroundColor: AppColor.botomNB,
//         borderColor: Theme.of(context).hoverColor,
//         indicatorColor: Colors.transparent,
//         indicatorBorderRadius: BorderRadius.circular(50),
//       ),
//       indicatorSize: const Size(50, 50),
//     );
//   }
// }

// extension on bool {
//   double? operator *(double other) {}
// }
