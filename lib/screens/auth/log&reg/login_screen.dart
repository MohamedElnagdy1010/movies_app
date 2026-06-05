
// // ignore_for_file: non_constant_identifier_names

// import 'package:flutter/material.dart';

// import 'package:gap/gap.dart';
// import 'package:movies_app/common/gen/assets.gen.dart';
// import 'package:movies_app/common/routes.dart';
// import 'package:movies_app/data/firebase_auth_service.dart';


// import 'package:movies_app/screens/auth/log&reg/forgetPassword.dart';
// import 'package:movies_app/widgets/custom_filled_button.dart';
// import 'package:movies_app/widgets/customtextfiled.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//   static const String routeName = "/LoginScreen";

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController email = TextEditingController();
//   final TextEditingController password = TextEditingController();
//   final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
//   bool isloading = false;

//   @override
//   void dispose() {
//     email.dispose();
//     password.dispose();
//     super.dispose();
//   }

//   Future<void> _login() async {
//     if (_formkey.currentState?.validate() == false) return;

//     setState(() => isloading = true);

//     try {
//       final user = await FirebaseAuthService().signInWithEmailAndPassword(
//         email.text.trim(),
//         password.text.trim(),
//       );

//       if (!mounted) return;
//       setState(() => isloading = false);

//       if (user != null) {
//         Navigator.pushReplacementNamed(context, AppRoutes.HomeView);
//       }
//     } on FirebaseAuthException catch (e) {
//       if (!mounted) return;
//       setState(() => isloading = false);

//       String errorMessage = 'Something went wrong';
//       if (e.code == 'user-not-found') {
//         errorMessage = 'No user found with this email';
//       } else if (e.code == 'wrong-password') {
//         errorMessage = 'Wrong password';
//       } else if (e.code == 'invalid-credential') {
//         errorMessage = 'Invalid email or password';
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
//       body: Form(
//         key: _formkey,
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.only(left: 10, right: 10, top: 5),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Center(child: Assets.images.splash.image(width: 150)),
//                   Gap(50),
//                   CustomTextField(
//                     hintText: 'Enter your email',
//                     prefixIconPath: Assets.icons.email.path,
//                     controller: email,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'This field cannot be empty';
//                       }
//                       return null;
//                     },
//                   ),
//                   Gap(16),
//                   CustomTextField(
//                     hintText: 'Enter your Password',
//                     prefixIconPath: Assets.icons.lock.path,
//                     isPassword: true,
//                     controller: password,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'This field cannot be empty';
//                       }
//                       return null;
//                     },
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       TextButton(
//                         onPressed: () {
//                           Navigator.pushNamed(
//                             context,
//                             ForgetPasswordScreen.routeName,
//                           );
//                         },
//                         child: Text(
//                           "Forget Password?",
//                           style: theme.textTheme.labelLarge!.copyWith(
//                             color: theme.hoverColor,
//                             decoration: TextDecoration.underline,
//                             decorationColor: theme.colorScheme.primary,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   Gap(33),
//                   CustomFilledButton(
//                     text: 'Login',
//                     isloading: isloading,
// // <<<<<<< HEAD
// //                     color: theme.hoverColor,

// //                     onPressed: () async {
// //                       if (_formkey.currentState!.validate()) {
// //                         setState(() {
// //                           isloading = true;
// //                         });

// //                         setState(() {
// //                           isloading = false;
// //                         });

                    
                    
// //                       }
                  
                  
// //                     },
// //                   ),
// //                       Gap(25),
// //                         Column(
// //                           crossAxisAlignment: CrossAxisAlignment.center,

// //                           children: [
// //                             RichText(
// //                               text: TextSpan(
// //                                 children: [
// //                                   TextSpan(
// //                                     text: "Don’t have an account ?",
// //                                     style: theme.textTheme.labelSmall,
// //                                   ),

// //                                   TextSpan(
// //                                     text: "creat one",
// //                                     style: theme.textTheme.labelSmall?.copyWith(
// //                                       color: theme.hoverColor,
// //                                       decoration: TextDecoration.lineThrough,
// //                                     ),
// //                                     recognizer: TapGestureRecognizer()
// //                                       ..onTap = () =>
// //                                           Navigator.pushReplacementNamed(
// //                                             context,
// //                                             RegisterScreen.routeName,
// //                                           ),
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),

// //                             Gap(32),

// //                             Row(
// //                               children: [
// //                                 Expanded(
// //                                   child: Divider(
// //                                     color: theme.hoverColor,
// //                                     thickness: 2,
// //                                     indent: 70,
// //                                     endIndent: 10,
// //                                   ),
// //                                 ),
// //                                 Text(
// //                                   "OR",
// //                                   style: theme.textTheme.titleMedium?.copyWith(
// //                                     color: theme.hoverColor,
// //                                   ),
// //                                 ),
// //                                 Expanded(
// //                                   child: Divider(
// //                                     color: theme.hoverColor,
// //                                     thickness: 2,
// //                                     indent: 10,
// //                                     endIndent: 70,
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),

// //                             Gap(24),
// //                             CustomFilledButton(
// //                               text: " Login with Google",
// //                               isloading: isloading,
// //                               onPressed: () {},
// //                               color: theme.hoverColor,
// //                               child: SvgPicture.asset(
// //                                 Assets.icons.aIconGoogle.path,
// //                               ),
// //                             ),

// //                             Gap(33),
// //                             CustomOutlinedButton(
// //                               side: BorderSide.none,
// //                               colorside: theme.hoverColor,
// //                               color: theme.primaryColor.withValues(alpha: .8),

// //                               onPressed: () {},
// //                               child: Row(
// //                                 mainAxisSize: MainAxisSize.min,
// //                                 children: [
// //                                   SvgPicture.asset(
// //                                     Assets.icons.usa.path,
// //                                     width: 50,
// //                                   ),
// //                                   Gap(10),
// //                                   SvgPicture.asset(
// //                                     Assets.icons.egypt.path,
// //                                     width: 50,
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           ],
// //                         )
                    
// // =======
// //                     onPressed: _login,
// //                   ),
// //                   Gap(25),
// //                   Column(
// //                     crossAxisAlignment: CrossAxisAlignment.center,
// //                     children: [
// //                       RichText(
// //                         text: TextSpan(
// //                           children: [
// //                             TextSpan(
// //                               text: "Don't have an account ? ",
// //                               style: theme.textTheme.labelSmall,
// //                             ),
// //                             TextSpan(
// //                               text: "Create one",
// //                               style: theme.textTheme.labelSmall?.copyWith(
// //                                 color: theme.hoverColor,
// //                                 decoration: TextDecoration.underline,
// //                                 decorationColor: theme.colorScheme.primary,
// //                               ),
// //                               recognizer: TapGestureRecognizer()
// //                                 ..onTap = () {
// //                                   Navigator.pushNamed(
// //                                     context,
// //                                     RegisterScreen.routeName,
// //                                   );
// //                                 },
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                       Gap(32),
// //                       Row(
// //                         children: [
// //                           Expanded(
// //                             child: Divider(
// //                               color: theme.hoverColor,
// //                               thickness: 2,
// //                               indent: 70,
// //                               endIndent: 10,
// //                             ),
// //                           ),
// //                           Text(
// //                             "OR",
// //                             style: theme.textTheme.titleMedium?.copyWith(
// //                               color: theme.hoverColor,
// //                             ),
// //                           ),
// //                           Expanded(
// //                             child: Divider(
// //                               color: theme.hoverColor,
// //                               thickness: 2,
// //                               indent: 10,
// //                               endIndent: 70,
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                       Gap(24),
// //                       CustomFilledButton(
// //                         text: "Login with Google",
// //                         isloading: isloading,
// //                         onPressed: () async {
// //                           setState(() => isloading = true);
// //                           await FirebaseAuthService.signInWithGoogle();
// //                           if (!mounted) return;
// //                           setState(() => isloading = false);
// //                           if (FirebaseAuth.instance.currentUser != null) {
// //                             Navigator.pushReplacementNamed(
// //                               context,
// //                               AppRoutes.HomeView,
// //                             );
// //                           }
// //                         },
// //                         child: SvgPicture.asset(Assets.icons.aIconGoogle.path),
// //                       ),
// //                       Gap(33),
// //                       const LanguageToggle(),
// //                     ],
// //                   ),
// // >>>>>>> 730519bb4849e204f6d24e868621dcfa2aba4d5f
//               )],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
