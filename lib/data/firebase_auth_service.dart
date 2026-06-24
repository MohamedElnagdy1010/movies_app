
// import 'package:google_sign_in/google_sign_in.dart';

// class FirebaseAuthService {
//   // Register
//   Future<User?> createAccountWithEmailAndPassword(
//     String email,
//     String password,
//     String name,
//   ) async {
//     try {
//       final credential = await FirebaseAuth.instance
//           .createUserWithEmailAndPassword(email: email, password: password);
//       await credential.user?.updateDisplayName(name);
//       return credential.user;
//     } on FirebaseAuthException {
//       rethrow;
//     } catch (e) {
//       rethrow;
//     }
//   }

//   // Login
//   Future<User?> signInWithEmailAndPassword(
//     String email,
//     String password,
//   ) async {
//     try {
//       final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return credential.user;
//     } on FirebaseAuthException {
//       rethrow;
//     } catch (e) {
//       rethrow;
//     }
//   }

//   // Forget Password
//   Future<void> forgetPassword(String email) async {
//     try {
//       await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
//     } on FirebaseAuthException {
//       rethrow;
//     } catch (e) {
//       rethrow;
//     }
//   }

//   // Google Sign-In
//   static Future<void> signInWithGoogle() async {
//     try {
//       final GoogleSignIn googleSignIn = GoogleSignIn.instance;
//       await googleSignIn.initialize(
//         serverClientId:
//             "462030907719-pbhdcn5771iisf6b64vve456joe6m6sd.apps.googleusercontent.com",
//       );
//       final GoogleSignInAccount? googleUser = await googleSignIn.authenticate();
//       if (googleUser == null) return;
//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;
//       final credential = auth.GoogleAuthProvider.credential(
//         idToken: googleAuth.idToken,
//       );
//       await FirebaseAuth.instance.signInWithCredential(credential);
//     } catch (e) {
//       print("Google Sign In Error: $e");
//     }
//   }
// }
