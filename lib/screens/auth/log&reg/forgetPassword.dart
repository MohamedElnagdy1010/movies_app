
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';

// import 'package:movies_app/common/gen/assets.gen.dart';
// import 'package:movies_app/data/firebase_auth_service.dart';
// import 'package:movies_app/widgets/custom_filled_button.dart';
// import 'package:movies_app/widgets/customtextfiled.dart';

// class ForgetPasswordScreen extends StatefulWidget {
//   static const String routeName = "/forgetPasswordScreen";
//   const ForgetPasswordScreen({super.key});

//   @override
//   State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
// }

// class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
//   final TextEditingController emailController = TextEditingController();
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   bool isLoading = false;

//   @override
//   void dispose() {
//     emailController.dispose();
//     super.dispose();
//   }

//   Future<void> _forgetPassword() async {
//     if (_formKey.currentState?.validate() == false) return;

//     setState(() => isLoading = true);

//     try {
//       await FirebaseAuthService().forgetPassword(emailController.text.trim());

//       if (!mounted) return;
//       setState(() => isLoading = false);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           backgroundColor: Theme.of(context).hoverColor,
//           content: Text(
//             "Reset link sent! Check your email",
//             style: Theme.of(context).textTheme.labelMedium?.copyWith(
//               color: Theme.of(context).primaryColor,
//             ),
//           ),
//         ),
//       );

//       Navigator.pop(context);
//     } on FirebaseAuthException catch (e) {
//       if (!mounted) return;
//       setState(() => isLoading = false);

//       String errorMessage = 'Something went wrong';
//       if (e.code == 'user-not-found') {
//         errorMessage = 'No account found with this email';
//       } else if (e.code == 'invalid-email') {
//         errorMessage = 'Invalid email address';
//       }

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           backgroundColor: Colors.redAccent,
//           content: Text(errorMessage),
//         ),
//       );
//     } catch (e) {
//       if (!mounted) return;
//       setState(() => isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           backgroundColor: Colors.redAccent,
//           content: Text('Something went wrong'),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios, color: theme.hoverColor),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           "Forget Password",
//           style: theme.textTheme.titleMedium?.copyWith(color: theme.hoverColor),
//         ),
//       ),
//       body: SafeArea(
//         child: Form(
//           key: _formKey,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Gap(20),
//                   Center(child: Assets.images.forgetPassword.image(width: 430)),
//                   Gap(24),
//                   CustomTextField(
//                     hintText: 'Enter your email',
//                     prefixIconPath: Assets.icons.email.path,
//                     controller: emailController,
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
//                   Gap(33),
//                   CustomFilledButton(
//                     text: 'Verify Email',
//                     isloading: isLoading,
//                     onPressed: _forgetPassword,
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
