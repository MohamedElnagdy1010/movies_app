// import 'package:flutter/foundation.dart';
// import 'package:movies_app/common/models/custom_user_model.dart';



// class AuthService {
//     static Future<String?> login(CustomUserModel user, String password) async {
//     try {
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: user.email,
//         password: password,
//       );
//     } on FirebaseAuthException catch (e) {
//       if (e.code == 'user-not-found') {
//         return 'No user found for that email.';
//       } else if (e.code == 'wrong-password') {
//         return 'Wrong password provided for that user.';
//       } else if (e.code == "invalid-credential") {
//         return "wrong email or password";
//       }
//       if (kDebugMode) {
//         print('CODE:->${e.code}');
//       }

//       return e.code.replaceAll("-", " ");
//     } catch (e) {
//       if (kDebugMode) {
//         print("ERROR:->$e");
//       }
//       return "something went wring";
//     }
//     return null;
//   }
  
// }