
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:movies_app/common/gen/assets.gen.dart';
// import 'package:movies_app/data/firebase_auth_service.dart';
// import 'package:movies_app/screens/auth/log&reg/login_screen.dart';
// import 'package:movies_app/widgets/custom_filled_button.dart';
// import 'package:movies_app/widgets/customtextfiled.dart';


// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});
//   static const String routeName = "/RegisterScreen";

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final TextEditingController name = TextEditingController();
//   final TextEditingController email = TextEditingController();
//   final TextEditingController password = TextEditingController();
//   final TextEditingController confirmPassword = TextEditingController();
//   final TextEditingController phone = TextEditingController();
//   final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
//   bool isloading = false;
//   int _selectedAvatar = 1;
//   late PageController _pageController;

//   List<String> avatar = [
//     Assets.images.gamer2.path,
//     Assets.images.gamer1.path,
//     Assets.images.gamer3.path,
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController(
//       initialPage: _selectedAvatar,
//       viewportFraction: 0.40,
//     );
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     name.dispose();
//     email.dispose();
//     password.dispose();
//     confirmPassword.dispose();
//     phone.dispose();
//     super.dispose();
//   }

//   Future<void> _register() async {
//     if (_formkey.currentState?.validate() == false) return;

//     setState(() => isloading = true);

//     try {
//       final user = await FirebaseAuthService()
//           .createAccountWithEmailAndPassword(
//             email.text.trim(),
//             password.text.trim(),
//             name.text.trim(),
//           );

//       if (!mounted) return;
//       setState(() => isloading = false);

//       if (user != null) {
//         Navigator.pushReplacementNamed(context, LoginScreen.routeName);
//       }
//     } on FirebaseAuthException catch (e) {
//       if (!mounted) return;
//       setState(() => isloading = false);

//       String errorMessage = 'Something went wrong';
//       if (e.code == 'email-already-in-use') {
//         errorMessage = 'Email is already in use';
//       } else if (e.code == 'weak-password') {
//         errorMessage = 'Password is too weak';
//       } else if (e.code == 'invalid-email') {
//         errorMessage = 'Invalid email address';
//       }

//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text(errorMessage)));
//     } catch (e) {
//       if (!mounted) return;
//       setState(() => isloading = false);
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Something went wrong')));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     ThemeData theme = Theme.of(context);
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () => Navigator.pop(context),
//           icon: Icon(
//             Icons.arrow_back_rounded,
//             color: theme.hoverColor,
//             size: 30,
//           ),
//         ),
//         title: Text(
//           "Register",
//           style: theme.textTheme.titleSmall!.copyWith(color: theme.hoverColor),
//         ),
//         centerTitle: true,
//       ),
//       body: Form(
//         key: _formkey,
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.only(left: 10, right: 10, top: 5),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   SizedBox(
//                     height: 200,
//                     child: PageView.builder(
//                       controller: _pageController,
//                       itemCount: avatar.length,

//                       itemBuilder: (context, index) {
//                         final isSelected = index == _selectedAvatar;
//                         return GestureDetector(
//                           onTap: () {
//                             _pageController.animateToPage(
//                               index,
//                               duration: const Duration(milliseconds: 400),
//                               curve: Curves.easeInOut,
//                             );
//                           },
//                           child: AnimatedScale(
//                             scale: isSelected ? 1.0 : 0.65,
//                             duration: const Duration(milliseconds: 350),
//                             curve: Curves.easeInOut,
//                             child: Container(
//                               decoration: isSelected
//                                   ? BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       border: Border.all(
//                                         color: Theme.of(
//                                           context,
//                                         ).colorScheme.primary,
//                                         width: 3,
//                                       ),
//                                       boxShadow: [
//                                         BoxShadow(
//                                           color: Theme.of(context)
//                                               .colorScheme
//                                               .primary
//                                               .withValues(alpha: .4),
//                                           blurRadius: 20,
//                                           spreadRadius: 2,
//                                         ),
//                                       ],
//                                     )
//                                   : null,
//                               child: Image.asset(
//                                 avatar[index],
//                                 fit: BoxFit.contain,
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text("Avatar", style: theme.textTheme.titleSmall),
//                     ],
//                   ),
//                   Gap(10),
//                   CustomTextField(
//                     hintText: 'Name',
//                     prefixIconPath: Assets.icons.user.path,
//                     controller: name,
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter your name';
//                       }
//                       return null;
//                     },
//                   ),
//                   Gap(16),
//                   CustomTextField(
//                     hintText: 'Email',
//                     prefixIconPath: Assets.icons.email.path,
//                     controller: email,
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter your email';
//                       }
//                       if (!RegExp(
//                         r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
//                       ).hasMatch(value.trim())) {
//                         return 'Enter a valid email';
//                       }
//                       return null;
//                     },
//                   ),
//                   Gap(16),
//                   CustomTextField(
//                     hintText: 'Password',
//                     prefixIconPath: Assets.icons.lock.path,
//                     isPassword: true,
//                     controller: password,
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter your password';
//                       }
//                       if (value.length < 6) {
//                         return 'Password must be at least 6 characters';
//                       }
//                       return null;
//                     },
//                   ),
//                   Gap(16),
//                   CustomTextField(
//                     hintText: 'Confirm Password',
//                     prefixIconPath: Assets.icons.lock.path,
//                     isPassword: true,
//                     controller: confirmPassword,
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please confirm your password';
//                       }
//                       if (value != password.text) {
//                         return 'Passwords do not match';
//                       }
//                       return null;
//                     },
//                   ),
//                   Gap(16),
//                   CustomTextField(
//                     hintText: 'Phone number',
//                     prefixIconPath: Assets.icons.phone.path,
//                     controller: phone,
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter your phone number';
//                       }
//                       return null;
//                     },
//                   ),
//                   Gap(33),
//                   CustomFilledButton(
//                     text: 'Create Account',
//                     isloading: isloading,
        
                
//                   ),
//                   Gap(25),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       RichText(
//                         text: TextSpan(
//                           children: [
//                             TextSpan(
//                               text: "Already have an account ? ",
//                               style: theme.textTheme.labelSmall,
//                             ),
//                             TextSpan(
//                               text: "Login",
//                               style: theme.textTheme.labelSmall?.copyWith(
//                                 color: theme.hoverColor,
//                                 decoration: TextDecoration.underline,
//                                 decorationColor: theme.colorScheme.primary,
//                               ),
//                               recognizer: TapGestureRecognizer()
//                                 ..onTap = () {
//                                   Navigator.pushNamed(
//                                     context,
//                                     LoginScreen.routeName,
//                                   );
//                                 },
//                             ),
//                           ],
//                         ),
//                       ),
//                       Gap(33),

//                       Gap(20),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
